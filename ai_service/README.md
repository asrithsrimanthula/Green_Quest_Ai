# GreenQuest AI — Image Verification Service

Separate Python microservice connected securely to the **Serverpod** backend via `X-AI-Service-Key`.

## Capabilities
- **Exact Duplicate Detection (`SHA-256`)** — identifies identical uploaded files across the platform and prevents repeat XP rewards.
- **Perceptual Similarity (`64-bit dHash`)** — detects resized, compressed, or slightly edited images.
- **Visual Embedding Similarity (`48-dim RGB/HSV/Edge cosine similarity`)** — compares color and spatial structure across users and within the same account.
- **Activity Relevance Scoring** — computes transparent, conservative category cue scores (foliage/soil for Tree Plantation, multi-category contrast for Waste Segregation, blue/reflective regions for Water Conservation, etc.).
- **Fraud Prevention Philosophy** — visually similar images are routed to **Manual Review**, never auto-labeled as fraud (recognizing that multiple participants may legitimately photograph the same public event). Images are treated as supporting signals, never sole proof.

## Running locally
```powershell
python ai_service/app.py
```
Listens on `http://127.0.0.1:8095` with endpoints:
- `GET /health`
- `POST /verify` (requires header `X-AI-Service-Key: greenquest-local-dev-key`, configurable via `GREENQUEST_AI_API_KEY` env var and `aiServiceApiKey` in `yugmora1_server/config/passwords.yaml`).

If the Python service is offline, Serverpod gracefully falls back to Dart-side SHA-256 duplicate checking and queues new photos for administrator review rather than silently failing or faking approval.
