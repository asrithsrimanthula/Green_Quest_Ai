import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import 'gq_glass.dart';
import 'gq_motion.dart';

/// Custom brand mark for GreenQuest AI.
class GreenQuestLogo extends StatelessWidget {
  final bool darkBackground;
  final double size;

  const GreenQuestLogo({
    super.key,
    this.darkBackground = false,
    this.size = 34,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = darkBackground ? Colors.white : GqColors.forestDeep;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [GqColors.emeraldBright, GqColors.forestMid],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(size * 0.30),
            boxShadow: [
              BoxShadow(
                color: GqColors.emerald.withValues(alpha: 0.28),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.eco_rounded,
            color: GqColors.sproutLime,
            size: size * 0.58,
          ),
        ),
        const SizedBox(width: 10),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'GreenQuest',
                style: GqTheme.display(
                  fontSize: size * 0.56,
                  color: textColor,
                  letterSpacing: -0.4,
                ),
              ),
              TextSpan(
                text: ' AI',
                style: GqTheme.display(
                  fontSize: size * 0.56,
                  color: darkBackground
                      ? GqColors.sproutLime
                      : GqColors.emerald,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GqSurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final VoidCallback? onTap;
  final Border? border;
  final bool enableHoverLift;
  final bool enableTilt3D;
  final bool enableSheen;
  final bool enableFloat;
  final double floatOffset;
  final GqGlassVariant variant;

  const GqSurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.onTap,
    this.border,
    this.enableHoverLift = true,
    this.enableTilt3D = false,
    this.enableSheen = false,
    this.enableFloat = false,
    this.floatOffset = 0,
    this.variant = GqGlassVariant.light,
  });

  @override
  Widget build(BuildContext context) {
    return GqGlassPanel(
      padding: padding,
      borderRadius: 22,
      variant: variant,
      tintColor: color,
      border: border,
      onTap: onTap,
      enableTilt3D: enableTilt3D || (enableHoverLift && onTap != null),
      enableSheen: enableSheen,
      enableFloat: enableFloat,
      floatOffset: floatOffset,
      child: child,
    );
  }
}

class DifficultyChip extends StatelessWidget {
  final ChallengeDifficulty difficulty;
  const DifficultyChip({super.key, required this.difficulty});

  @override
  Widget build(BuildContext context) {
    final fg = GqColors.difficultyColor(difficulty);
    final bg = GqColors.difficultyBg(difficulty);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Text(
        GqColors.difficultyLabel(difficulty),
        style: TextStyle(
          color: fg,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final SubmissionStatus status;
  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final fg = GqColors.statusColor(status);
    final bg = GqColors.statusBg(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Text(
        GqColors.statusLabel(status),
        style: TextStyle(
          color: fg,
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class XpPill extends StatelessWidget {
  final int xp;
  final bool dark;
  const XpPill({super.key, required this.xp, this.dark = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: dark
              ? [
                  GqColors.sproutLime.withValues(alpha: 0.24),
                  GqColors.emeraldBright.withValues(alpha: 0.14),
                ]
              : [
                  GqColors.mintWash.withValues(alpha: 0.90),
                  Colors.white.withValues(alpha: 0.72),
                ],
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: dark
              ? GqColors.sproutLime.withValues(alpha: 0.55)
              : GqColors.emeraldBright.withValues(alpha: 0.42),
        ),
        boxShadow: [
          BoxShadow(
            color: (dark ? GqColors.sproutLime : GqColors.emeraldBright)
                .withValues(alpha: 0.22),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.bolt_rounded,
            size: 14,
            color: dark ? GqColors.sproutLime : GqColors.emeraldBright,
          ),
          const SizedBox(width: 2),
          Text(
            '$xp XP',
            style: GqTheme.mono(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: dark ? GqColors.sproutLime : GqColors.forestMid,
            ),
          ),
        ],
      ),
    );
  }
}

class UserAvatar extends StatefulWidget {
  final String displayName;
  final String? avatarUrl;
  final Uint8List? previewBytes;
  final double size;
  final Color? bg;

  const UserAvatar({
    super.key,
    required this.displayName,
    this.avatarUrl,
    this.previewBytes,
    this.size = 38,
    this.bg,
  });

  /// Stores decoded avatar bytes locally after an upload so the new DP renders
  /// instantaneously across all widgets without waiting for a refetch.
  static void primeCache(String avatarUrl, Uint8List bytes) {
    if (avatarUrl.isEmpty) return;
    if (_avatarCache.length >= 60) {
      _avatarCache.remove(_avatarCache.keys.first);
    }
    _avatarCache[avatarUrl] = bytes;
  }

  /// Removes an entry from the in-memory avatar cache.
  static void evictCache(String avatarUrl) {
    _avatarCache.remove(avatarUrl);
  }

  static final Map<String, Uint8List> _avatarCache = {};
  static final Map<String, Future<Uint8List?>> _avatarPending = {};

  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar> {
  Uint8List? _bytes;
  String? _loadedForUrl;

  @override
  void initState() {
    super.initState();
    _resolveAvatar();
  }

  @override
  void didUpdateWidget(covariant UserAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.avatarUrl != widget.avatarUrl ||
        oldWidget.previewBytes != widget.previewBytes) {
      _resolveAvatar();
    }
  }

  void _resolveAvatar() {
    if (widget.previewBytes != null) {
      _bytes = widget.previewBytes;
      _loadedForUrl = null;
      return;
    }
    final url = widget.avatarUrl?.trim() ?? '';
    if (url.isEmpty) {
      _bytes = null;
      _loadedForUrl = null;
      return;
    }
    if (url.startsWith('data:')) {
      final comma = url.indexOf(',');
      if (comma != -1) {
        try {
          _bytes = base64Decode(url.substring(comma + 1));
          _loadedForUrl = url;
          return;
        } catch (_) {}
      }
      _bytes = null;
      _loadedForUrl = url;
      return;
    }
    if (!url.startsWith('/gq-media?')) {
      _bytes = null;
      _loadedForUrl = url;
      return;
    }

    final cached = UserAvatar._avatarCache[url];
    if (cached != null) {
      _bytes = cached;
      _loadedForUrl = url;
      return;
    }

    if (_loadedForUrl == url) return;
    _bytes = null;
    _loadedForUrl = url;

    final pending = UserAvatar._avatarPending.putIfAbsent(
      url,
      () => _fetchAvatarBytes(url),
    );
    pending.then((decoded) {
      UserAvatar._avatarPending.remove(url);
      if (decoded != null) {
        UserAvatar.primeCache(url, decoded);
      }
      if (!mounted) return;
      if ((widget.avatarUrl?.trim() ?? '') == url &&
          widget.previewBytes == null) {
        setState(() => _bytes = decoded);
      }
    });
  }

  static Future<Uint8List?> _fetchAvatarBytes(String avatarUrl) async {
    try {
      final dataUri = await client.publicShowcase.getAvatarDataUri(avatarUrl);
      if (dataUri == null) return null;
      final comma = dataUri.indexOf(',');
      if (comma == -1) return null;
      return base64Decode(dataUri.substring(comma + 1));
    } catch (_) {
      return null;
    }
  }

  Widget _buildInitials() {
    final trimmed = widget.displayName.trim();
    final parts = trimmed.split(RegExp(r'\s+'));
    final initials = parts.length >= 2
        ? '${parts[0][0]}${parts[1][0]}'.toUpperCase()
        : (trimmed.isNotEmpty
              ? trimmed.substring(0, math.min(2, trimmed.length)).toUpperCase()
              : 'GQ');
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            widget.bg ?? GqColors.emerald,
            GqColors.forestDeep,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: widget.size * 0.36,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bytes = widget.previewBytes ?? _bytes;
    if (bytes != null) {
      return ClipOval(
        child: Image.memory(
          bytes,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildInitials(),
        ),
      );
    }

    final url = widget.avatarUrl?.trim() ?? '';
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return ClipOval(
        child: Image.network(
          url,
          width: widget.size,
          height: widget.size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildInitials(),
        ),
      );
    }

    return _buildInitials();
  }
}

class StatKpiCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;
  final String? subtext;

  const StatKpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accent = GqColors.emerald,
    this.subtext,
  });

  @override
  Widget build(BuildContext context) {
    return GqSurfaceCard(
      padding: const EdgeInsets.all(18),
      enableTilt3D: true,
      enableSheen: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const Spacer(),
              if (subtext != null)
                Text(
                  subtext!,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: GqColors.inkSubtle,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          GqAnimatedValueText(
            value,
            style: GqTheme.mono(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: GqColors.forestDeep,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: GqColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: GqColors.mintWash,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: GqColors.mintBorder.withValues(alpha: 0.7),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.eco_rounded,
                      size: 12,
                      color: GqColors.forestMid,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      eyebrow.toUpperCase(),
                      style: GqTheme.mono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: GqColors.forestMid,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: GqTheme.display(
                  fontSize: 28,
                  color: GqColors.forestDeep,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 14.5,
                    color: GqColors.inkMuted,
                    height: 1.5,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 16),
          trailing!,
        ],
      ],
    );
  }
}

class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Widget? action;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return GqSurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GqAmbientIcon(
              amplitude: 4,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: GqColors.mintWash,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 32, color: GqColors.forestMid),
              ),
            ),
            const SizedBox(height: 14),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: 18),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Decorative category visual banner used when an example card has no user photo.
class EcoCategoryVisual extends StatelessWidget {
  final String categoryName;
  final String iconName;
  final double height;

  const EcoCategoryVisual({
    super.key,
    required this.categoryName,
    required this.iconName,
    this.height = 150,
  });

  List<Color> _gradient() {
    final l = categoryName.toLowerCase();
    if (l.contains('tree')) {
      return [const Color(0xFF14532D), const Color(0xFF22C55E)];
    }
    if (l.contains('water')) {
      return [const Color(0xFF0C4A6E), const Color(0xFF0EA5E9)];
    }
    if (l.contains('energy')) {
      return [const Color(0xFF78350F), const Color(0xFFF59E0B)];
    }
    if (l.contains('plastic')) {
      return [const Color(0xFF134E4A), const Color(0xFF14B8A6)];
    }
    if (l.contains('recycl')) {
      return [const Color(0xFF166534), const Color(0xFF4ADE80)];
    }
    if (l.contains('cleanup')) {
      return [const Color(0xFF1E3A2F), const Color(0xFF34D399)];
    }
    if (l.contains('waste')) {
      return [const Color(0xFF365314), const Color(0xFF84CC16)];
    }
    return [GqColors.forestDeep, GqColors.emeraldBright];
  }

  @override
  Widget build(BuildContext context) {
    final colors = _gradient();
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            top: -18,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            left: -26,
            bottom: -30,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.08),
              ),
            ),
          ),
          Center(
            child: Icon(
              GqColors.iconFromName(iconName),
              size: height * 0.38,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

/// Loads a private submission evidence image via authenticated Serverpod RPC
/// (`getEvidenceDataUri`), keeping unconsented photos protected.
class PrivateEvidenceImage extends StatefulWidget {
  final int submissionId;
  final String fallbackCategory;
  final String fallbackIcon;
  final double height;

  const PrivateEvidenceImage({
    super.key,
    required this.submissionId,
    required this.fallbackCategory,
    required this.fallbackIcon,
    this.height = 170,
  });

  @override
  State<PrivateEvidenceImage> createState() => _PrivateEvidenceImageState();
}

class _PrivateEvidenceImageState extends State<PrivateEvidenceImage> {
  Uint8List? _bytes;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final dataUri = await client.submission.getEvidenceDataUri(
        widget.submissionId,
      );
      final comma = dataUri.indexOf(',');
      if (comma != -1) {
        final decoded = base64Decode(dataUri.substring(comma + 1));
        if (mounted) {
          setState(() {
            _bytes = decoded;
            _loading = false;
          });
        }
        return;
      }
    } catch (_) {
      // Show clean category placeholder if unavailable.
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Container(
        height: widget.height,
        color: GqColors.surfaceAlt,
        alignment: Alignment.center,
        child: const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    if (_bytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          _bytes!,
          height: widget.height,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: EcoCategoryVisual(
        categoryName: widget.fallbackCategory,
        iconName: widget.fallbackIcon,
        height: widget.height,
      ),
    );
  }
}

/// Crisp custom-painted vertical bar chart for weekly/monthly analytics trends.
class SimpleBarChart extends StatelessWidget {
  final List<TimeSeriesPointDto> points;
  final Color barColor;
  final double height;

  const SimpleBarChart({
    super.key,
    required this.points,
    this.barColor = GqColors.emerald,
    this.height = 190,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = points.isEmpty
        ? 1
        : math.max(1, points.map((e) => e.count).reduce(math.max));

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final p in points)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${p.count}',
                      style: GqTheme.mono(
                        fontSize: 11,
                        color: GqColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Flexible(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final targetH = p.count == 0
                              ? 6.0
                              : math.max(
                                  10.0,
                                  constraints.maxHeight * (p.count / maxVal),
                                );
                          final disableMotion = MediaQuery.disableAnimationsOf(
                            context,
                          );
                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween<double>(
                                begin: disableMotion ? targetH : 4.0,
                                end: targetH,
                              ),
                              duration: disableMotion
                                  ? Duration.zero
                                  : const Duration(milliseconds: 850),
                              curve: Curves.easeOutCubic,
                              builder: (_, h, _) => Container(
                                width: double.infinity,
                                height: h,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      p.count == 0
                                          ? GqColors.border
                                          : GqColors.emeraldBright.withValues(
                                              alpha: 0.85,
                                            ),
                                      p.count == 0 ? GqColors.border : barColor,
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(9),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      p.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: GqColors.inkSubtle,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Resolves relative Serverpod `/gq-media?...` paths against the client host.
String resolveMediaUrl(String? path) {
  if (path == null || path.isEmpty) return '';
  if (path.startsWith('http://') || path.startsWith('https://')) return path;
  final host = client.host.endsWith('/')
      ? client.host.substring(0, client.host.length - 1)
      : client.host;
  return '$host${path.startsWith('/') ? path : '/$path'}';
}

String friendlyDate(DateTime dt) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final local = dt.toLocal();
  return '${months[local.month - 1]} ${local.day}, ${local.year}';
}
