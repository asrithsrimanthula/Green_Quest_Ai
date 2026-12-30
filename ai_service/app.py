"""GreenQuest AI — Image Verification & Duplicate Detection Microservice.

Uses Starlette + Pillow + NumPy to provide:
1. Exact duplicate hashing (SHA-256)
2. Perceptual hashing (64-bit dHash) to detect resized/compressed/edited photos
3. Visual embedding (48-dim L2-normalized color/luminance/edge vector) with
   cosine similarity for cross-user and same-user similarity detection
4. Honest, conservative category-relevance visual cue scoring

Never claims that a photograph alone proves an environmental activity occurred.
Uncertain or visually similar cases are flagged for human administrator review.
"""

from __future__ import annotations

import base64
import hashlib
import io
import json
import os
import smtplib
import ssl
from email.message import EmailMessage
from typing import Any

import numpy as np
from PIL import Image, ImageOps
from starlette.applications import Starlette
from starlette.requests import Request
from starlette.responses import JSONResponse
from starlette.routing import Route

API_KEY = os.environ.get("GREENQUEST_AI_API_KEY", "greenquest-local-dev-key")
MODEL_VERSION = "greenquest-pil-numpy-1.0"
MAX_IMAGE_PIXELS = 25_000_000
Image.MAX_IMAGE_PIXELS = MAX_IMAGE_PIXELS


def compute_dhash_hex(img: Image.Image) -> str:
    """Computes a 64-bit horizontal difference hash (dHash) as 16 hex chars."""
    gray = ImageOps.grayscale(img).resize((9, 8), Image.Resampling.LANCZOS)
    arr = np.asarray(gray, dtype=np.int16)
    diff = arr[:, 1:] > arr[:, :-1]
    bits = diff.flatten()
    value = 0
    for bit in bits:
        value = (value << 1) | int(bool(bit))
    return f"{value:016x}"


def hamming_distance_hex(a: str, b: str) -> int:
    if not a or not b or len(a) != len(b):
        return 64
    try:
        return (int(a, 16) ^ int(b, 16)).bit_count()
    except ValueError:
        return 64


def compute_embedding(img: Image.Image) -> list[float]:
    """Computes a compact 48-dim L2-normalized RGB+HSV+edge visual embedding."""
    small = img.convert("RGB").resize((128, 128), Image.Resampling.BILINEAR)
    rgb = np.asarray(small, dtype=np.float32) / 255.0

    # 8-bin histograms for R, G, B (24 dims)
    r_hist, _ = np.histogram(rgb[:, :, 0], bins=8, range=(0.0, 1.0))
    g_hist, _ = np.histogram(rgb[:, :, 1], bins=8, range=(0.0, 1.0))
    b_hist, _ = np.histogram(rgb[:, :, 2], bins=8, range=(0.0, 1.0))

    # Convert to HSV for saturation & hue distribution (16 dims)
    hsv_img = small.convert("HSV")
    hsv = np.asarray(hsv_img, dtype=np.float32) / 255.0
    h_hist, _ = np.histogram(hsv[:, :, 0], bins=8, range=(0.0, 1.0))
    s_hist, _ = np.histogram(hsv[:, :, 1], bins=8, range=(0.0, 1.0))

    # Spatial luminance grid 2x2 + horizontal/vertical gradient energy (8 dims)
    gray = np.mean(rgb, axis=2)
    q_tl = float(np.mean(gray[:64, :64]))
    q_tr = float(np.mean(gray[:64, 64:]))
    q_bl = float(np.mean(gray[64:, :64]))
    q_br = float(np.mean(gray[64:, 64:]))
    gx = np.abs(np.diff(gray, axis=1))
    gy = np.abs(np.diff(gray, axis=0))
    edge_mean = float(0.5 * (np.mean(gx) + np.mean(gy)))
    edge_std = float(0.5 * (np.std(gx) + np.std(gy)))
    contrast = float(np.std(gray))
    brightness = float(np.mean(gray))

    spatial = np.array(
        [q_tl, q_tr, q_bl, q_br, edge_mean * 4.0, edge_std * 4.0, contrast * 2.0, brightness],
        dtype=np.float32,
    )

    vec = np.concatenate(
        [
            r_hist.astype(np.float32),
            g_hist.astype(np.float32),
            b_hist.astype(np.float32),
            h_hist.astype(np.float32),
            s_hist.astype(np.float32),
            spatial * 1000.0,
        ]
    )
    norm = float(np.linalg.norm(vec))
    if norm > 1e-8:
        vec = vec / norm
    return [round(float(x), 5) for x in vec.tolist()]


def cosine_similarity(a: list[float], b: list[float]) -> float:
    if not a or not b or len(a) != len(b):
        return 0.0
    va = np.asarray(a, dtype=np.float32)
    vb = np.asarray(b, dtype=np.float32)
    denom = float(np.linalg.norm(va) * np.linalg.norm(vb))
    if denom <= 1e-8:
        return 0.0
    return float(np.clip(np.dot(va, vb) / denom, 0.0, 1.0))


def score_activity_relevance(
    img: Image.Image,
    category: str,
    keywords: list[str],
) -> tuple[float, list[str]]:
    """Computes conservative, explainable visual cue relevance for a category."""
    small = img.convert("RGB").resize((160, 160), Image.Resampling.BILINEAR)
    rgb = np.asarray(small, dtype=np.float32) / 255.0
    r, g, b = rgb[:, :, 0], rgb[:, :, 1], rgb[:, :, 2]
    gray = 0.299 * r + 0.587 * g + 0.114 * b

    brightness = float(np.mean(gray))
    contrast = float(np.std(gray))
    gx = np.abs(np.diff(gray, axis=1))
    gy = np.abs(np.diff(gray, axis=0))
    edge_density = float(0.5 * (np.mean(gx) + np.mean(gy)))

    # Reject completely blank / flat / extremely dark screenshots from auto-approval
    if contrast < 0.04 or edge_density < 0.008 or brightness < 0.06:
        return 0.12, ["low_visual_detail"]

    # Color region ratios
    green_mask = (g > r + 0.04) & (g > b + 0.03) & (g > 0.18)
    green_ratio = float(np.mean(green_mask))

    blue_mask = (b > r + 0.05) & (b > g + 0.01) & (b > 0.20)
    blue_ratio = float(np.mean(blue_mask))

    soil_mask = (r > 0.22) & (g > 0.14) & (b < 0.28) & (r > b + 0.08)
    soil_ratio = float(np.mean(soil_mask))

    hsv = np.asarray(small.convert("HSV"), dtype=np.float32) / 255.0
    sat_ratio = float(np.mean(hsv[:, :, 1] > 0.30))
    high_bright_ratio = float(np.mean(gray > 0.72))

    # Color diversity heuristic (useful for waste segregation / recycling / posters)
    q_r = (r * 3).astype(np.int32)
    q_g = (g * 3).astype(np.int32)
    q_b = (b * 3).astype(np.int32)
    unique_colors = len(np.unique(q_r * 16 + q_g * 4 + q_b))

    cat = category.lower()
    score = 0.42
    labels: list[str] = ["photo_quality_ok"]

    if "tree" in cat or "plant" in cat:
        if green_ratio >= 0.12:
            score += 0.28
            labels.append("foliage_green_detected")
        elif green_ratio >= 0.05:
            score += 0.16
            labels.append("partial_vegetation")
        if soil_ratio >= 0.08:
            score += 0.15
            labels.append("soil_earth_tones")
        if edge_density >= 0.04:
            score += 0.08
            labels.append("natural_texture")
    elif "water" in cat:
        if blue_ratio >= 0.10:
            score += 0.28
            labels.append("water_or_blue_container")
        if high_bright_ratio >= 0.15:
            score += 0.12
            labels.append("reflective_highlights")
        if green_ratio >= 0.05:
            score += 0.08
            labels.append("plant_irrigation_context")
    elif "waste" in cat or "recycl" in cat:
        if unique_colors >= 20:
            score += 0.20
            labels.append("multi_category_color_diversity")
        if sat_ratio >= 0.22:
            score += 0.14
            labels.append("distinct_containers_or_labels")
        if edge_density >= 0.045:
            score += 0.12
            labels.append("detailed_object_scene")
    elif "cleanup" in cat:
        if brightness >= 0.30:
            score += 0.14
            labels.append("daylight_outdoor_exposure")
        if green_ratio >= 0.08 or soil_ratio >= 0.08:
            score += 0.16
            labels.append("park_or_ground_surface")
        if edge_density >= 0.045:
            score += 0.15
            labels.append("scene_complexity_ok")
    elif "plastic" in cat:
        if unique_colors >= 16 and edge_density >= 0.035:
            score += 0.22
            labels.append("everyday_reusable_items_scene")
        if sat_ratio >= 0.18:
            score += 0.10
            labels.append("distinct_item_contrast")
    elif "energy" in cat:
        if high_bright_ratio >= 0.18:
            score += 0.22
            labels.append("daylight_or_lighting_contrast")
        if edge_density >= 0.03:
            score += 0.14
            labels.append("indoor_setup_detail")
    else:
        # Sustainable lifestyle / awareness campaign
        if unique_colors >= 18 and edge_density >= 0.035:
            score += 0.22
            labels.append("rich_activity_scene")
        if green_ratio >= 0.08 or sat_ratio >= 0.25:
            score += 0.14
            labels.append("eco_visual_cues")

    # Conservative cap so heuristic vision signals always remain honest
    if brightness >= 0.25 and brightness <= 0.85 and contrast >= 0.14:
        labels.append("good_lighting")
        score += 0.05

    if keywords:
        labels.append(f"category:{category}")

    return round(float(np.clip(score, 0.0, 0.94)), 3), labels


async def health(request: Request) -> JSONResponse:
    return JSONResponse(
        {
            "status": "ok",
            "service": "GreenQuest AI Image Verification",
            "model_version": MODEL_VERSION,
        }
    )


async def verify(request: Request) -> JSONResponse:
    provided_key = request.headers.get("X-AI-Service-Key", "")
    if API_KEY and provided_key != API_KEY:
        return JSONResponse({"error": "Unauthorized"}, status_code=401)

    try:
        payload: dict[str, Any] = await request.json()
    except Exception:
        return JSONResponse({"error": "Invalid JSON payload"}, status_code=400)

    b64_data = payload.get("image_base64")
    if not isinstance(b64_data, str) or not b64_data.strip():
        return JSONResponse({"error": "Missing image_base64"}, status_code=400)

    try:
        image_bytes = base64.b64decode(b64_data)
    except Exception:
        return JSONResponse({"error": "Invalid base64 image data"}, status_code=400)

    sha256_hash = hashlib.sha256(image_bytes).hexdigest()

    try:
        with Image.open(io.BytesIO(image_bytes)) as raw_img:
            img = ImageOps.exif_transpose(raw_img).convert("RGB")
            width, height = img.size
            if width < 80 or height < 80:
                return JSONResponse(
                    {
                        "sha256_hash": sha256_hash,
                        "perceptual_hash": compute_dhash_hex(img),
                        "color_histogram": compute_embedding(img),
                        "similarity_score": 0.0,
                        "similar_submission_id": None,
                        "activity_relevance_score": 0.15,
                        "matched_labels": ["image_resolution_too_low"],
                        "model_version": MODEL_VERSION,
                    }
                )
            dhash = compute_dhash_hex(img)
            embedding = compute_embedding(img)
            category = str(payload.get("challenge_category", ""))
            keywords = [
                str(k) for k in payload.get("verification_keywords", []) if isinstance(k, str)
            ]
            relevance_score, matched_labels = score_activity_relevance(img, category, keywords)
    except Exception as exc:
        return JSONResponse(
            {"error": f"Could not decode image: {exc}"},
            status_code=400,
        )

    best_sim = 0.0
    similar_submission_id = None
    existing = payload.get("existing_fingerprints", [])
    if isinstance(existing, list):
        for item in existing:
            if not isinstance(item, dict):
                continue
            cand_hash = str(item.get("perceptual_hash") or "")
            dist = hamming_distance_hex(dhash, cand_hash)
            hash_sim = max(0.0, 1.0 - (dist / 64.0))

            emb_sim = 0.0
            raw_hist = item.get("color_histogram")
            if isinstance(raw_hist, str) and raw_hist.strip():
                try:
                    parsed = json.loads(raw_hist)
                    if isinstance(parsed, list):
                        emb_sim = cosine_similarity(embedding, [float(v) for v in parsed])
                except Exception:
                    emb_sim = 0.0
            elif isinstance(raw_hist, list):
                emb_sim = cosine_similarity(embedding, [float(v) for v in raw_hist])

            combined = max(hash_sim, 0.55 * hash_sim + 0.45 * emb_sim)
            if combined > best_sim:
                best_sim = combined
                similar_submission_id = item.get("submission_id")

    return JSONResponse(
        {
            "sha256_hash": sha256_hash,
            "perceptual_hash": dhash,
            "color_histogram": embedding,
            "similarity_score": round(float(best_sim), 4),
            "similar_submission_id": similar_submission_id,
            "activity_relevance_score": relevance_score,
            "matched_labels": matched_labels,
            "model_version": MODEL_VERSION,
        }
    )


async def send_email(request: Request) -> JSONResponse:
    provided_key = request.headers.get("X-AI-Service-Key", "")
    if API_KEY and provided_key != API_KEY:
        return JSONResponse({"error": "Unauthorized"}, status_code=401)

    try:
        payload: dict[str, Any] = await request.json()
    except Exception:
        return JSONResponse({"error": "Invalid JSON payload"}, status_code=400)

    sender_email = str(
        payload.get("sender_email")
        or os.environ.get("GREENQUEST_GMAIL_USER", "")
    ).strip()
    app_password = str(
        payload.get("app_password")
        or os.environ.get("GREENQUEST_GMAIL_APP_PASSWORD", "")
    ).strip().replace(" ", "")
    to_email = str(payload.get("to_email") or "").strip()
    subject = str(payload.get("subject") or "").strip()
    text_body = str(payload.get("text_body") or "").strip()
    html_body = str(payload.get("html_body") or "").strip()

    if not sender_email or not app_password:
        return JSONResponse(
            {
                "sent": False,
                "smtp_configured": False,
                "error": "Gmail SMTP sender credentials are not configured.",
            },
            status_code=503,
        )

    if not to_email or not subject or not text_body:
        return JSONResponse(
            {"sent": False, "error": "Missing to_email, subject, or text_body."},
            status_code=400,
        )

    msg = EmailMessage()
    msg["From"] = f"GreenQuest AI <{sender_email}>"
    msg["To"] = to_email
    msg["Subject"] = subject
    msg.set_content(text_body)
    if html_body:
        msg.add_alternative(html_body, subtype="html")

    try:
        context = ssl.create_default_context()
        with smtplib.SMTP("smtp.gmail.com", 587, timeout=15) as server:
            server.ehlo()
            server.starttls(context=context)
            server.ehlo()
            server.login(sender_email, app_password)
            server.send_message(msg)
        return JSONResponse({"sent": True, "smtp_configured": True})
    except smtplib.SMTPAuthenticationError:
        return JSONResponse(
            {
                "sent": False,
                "smtp_configured": True,
                "error": "Gmail authentication failed. Please verify your Gmail address and 16-character Google App Password.",
            },
            status_code=502,
        )
    except Exception as exc:
        return JSONResponse(
            {"sent": False, "smtp_configured": True, "error": f"SMTP error: {exc}"},
            status_code=502,
        )


app = Starlette(
    routes=[
        Route("/health", health, methods=["GET"]),
        Route("/verify", verify, methods=["POST"]),
        Route("/send-email", send_email, methods=["POST"]),
    ]
)

if __name__ == "__main__":
    import uvicorn

    port = int(os.environ.get("PORT", "8095"))
    host = os.environ.get("HOST", "127.0.0.1" if port == 8095 else "0.0.0.0")
    uvicorn.run(app, host=host, port=port)
