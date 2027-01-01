import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'tap_surface.dart';

/// Rounded square with an icon.
class IconTile extends StatelessWidget {
  const IconTile(
    this.icon, {
    super.key,
    this.size = 42,
    this.iconSize = 20,
    this.radius = 13,
    this.color,
    this.iconColor,
  });

  final AppIcons icon;
  final double size;
  final double iconSize;
  final double radius;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color ?? colors.neutral,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: AppIcon(icon, size: iconSize, color: iconColor ?? colors.icon),
    );
  }
}

/// Content of an [ActivityRow]: an invoice, a debtor or a ledger entry.
class ActivityData {
  const ActivityData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    this.valueTone = Tone.neutral,
    this.badge,
    this.badgeTone = Tone.neutral,
    this.caption,
    this.to,
    this.raised = false,
  });

  /// Title and detail sit near the top of the row.
  final bool raised;
  final AppIcons icon;
  final String title;
  final String subtitle;
  final String value;
  final Tone valueTone;

  /// Coloured label under the value.
  final String? badge;
  final Tone badgeTone;

  /// Plain text under the value, when there is no [badge].
  final String? caption;
  final String? to;
}

/// Row of a history list, with a divider below.
class ActivityRow extends StatelessWidget {
  const ActivityRow(
    this.data, {
    super.key,
    this.titleSize = 16,
    this.height = 72,
    this.onTap,
  });

  final ActivityData data;

  /// Runs instead of opening the path in [data].
  final VoidCallback? onTap;
  final double titleSize;
  final double height;

  static BadgeColors _colors(AppColors colors, Tone tone) => switch (tone) {
    Tone.neutral => BadgeColors(
      background: colors.neutral,
      text: colors.textPrimary,
    ),
    Tone.positive => colors.success,
    Tone.caution => colors.warning,
    Tone.critical => colors.danger,
  };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = data.to;
    final badge = data.badge;
    final badgeColors = _colors(colors, data.badgeTone);
    return InkWell(
      onTap: onTap ?? (path == null ? null : () => context.go(path)),
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.divider)),
        ),
        padding: EdgeInsets.symmetric(vertical: data.raised ? 3 : 8),
        child: Row(
          children: [
            IconTile(data.icon),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: AppText.medium(
                      titleSize,
                      line: 27,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    data.subtitle,
                    style: AppText.regular(
                      11,
                      line: 22,
                      color: colors.textHint,
                    ),
                  ),
                  if (data.raised) const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  data.value,
                  style: AppText.bold(
                    data.caption == null ? 15 : 16,
                    line: 28,
                    color: data.valueTone == Tone.neutral
                        ? colors.textPrimary
                        : _colors(colors, data.valueTone).text,
                  ),
                ),
                if (badge != null)
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: badgeColors.background,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      badge,
                      style: AppText.medium(
                        11,
                        line: 22,
                        color: badgeColors.text,
                      ),
                    ),
                  )
                else if (data.caption != null)
                  Text(
                    data.caption!,
                    style: AppText.regular(
                      11,
                      line: 20,
                      color: colors.textHint,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Yellow card with an icon and one large figure.
class FigureCard extends StatelessWidget {
  const FigureCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.unit,
    this.caption,
    this.to,
    this.color,
    this.valueSize = 32,
  });

  final AppIcons icon;
  final String label;
  final String value;
  final String? unit;
  final String? caption;
  final String? to;
  final Color? color;
  final double valueSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    final small = AppText.regular(14, line: 24, color: colors.onSummary);
    return TapSurface(
      color: color ?? colors.summary,
      radius: 18,
      onTap: path == null ? null : () => context.go(path),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: small),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text.rich(
                      TextSpan(
                        text: value,
                        style: AppText.bold(
                          valueSize,
                          line: valueSize > 32 ? 36 : 42,
                          color: colors.summaryValue,
                        ),
                        children: [
                          if (unit != null)
                            TextSpan(text: '  $unit', style: small),
                        ],
                      ),
                    ),
                  ),
                  if (caption != null)
                    Text(
                      caption!,
                      style: AppText.regular(
                        12,
                        line: 22,
                        color: colors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: IconTile(
                icon,
                size: 48,
                iconSize: 26,
                radius: 14,
                color: colors.summaryTile,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Stock count tinted by how low it is.
class StockBadge extends StatelessWidget {
  const StockBadge(this.count, {super.key, this.tone = Tone.neutral});

  final String count;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final toned = colors.tone(tone);
    return Container(
      width: 56,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone == Tone.neutral ? colors.page : toned.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count,
        textDirection: TextDirection.ltr,
        style: AppText.bold(18, line: 36, color: toned.text),
      ),
    );
  }
}

/// Selectable card with a title, a detail and a bold value.
class PickRow extends StatelessWidget {
  const PickRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    this.selected = false,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String value;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      child: TapSurface(
        color: colors.card,
        radius: 15,
        borderColor: selected ? colors.brand : null,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 78),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppText.medium(
                        15,
                        line: 28,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: AppText.regular(
                        12,
                        line: 28,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                value,
                style: AppText.bold(18, line: 52, color: colors.textPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
