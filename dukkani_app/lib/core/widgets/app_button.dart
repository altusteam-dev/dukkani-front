import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'tap_surface.dart';

enum AppButtonKind {
  primary,
  neutral,
  card,
  cardDanger,
  pageDanger,
  danger,
  soft,
}

/// Full-width button. [to] opens a path; [onTap] wins when both are given.
class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    super.key,
    this.kind = AppButtonKind.primary,
    this.to,
    this.onTap,
    this.icon,
    this.height = 52,
    this.enabled = true,
    this.leaving,
  });

  const AppButton.card(
    this.label, {
    super.key,
    this.to,
    this.onTap,
    this.icon,
    this.height = 48,
    this.enabled = true,
  }) : leaving = null,
       kind = AppButtonKind.card;

  const AppButton.danger(
    this.label, {
    super.key,
    this.to,
    this.onTap,
    this.icon,
    this.height = 52,
    this.enabled = true,
  }) : leaving = null,
       kind = AppButtonKind.danger;

  const AppButton.neutral(
    this.label, {
    super.key,
    this.to,
    this.onTap,
    this.icon,
    this.height = 48,
    this.enabled = true,
  }) : leaving = null,
       kind = AppButtonKind.neutral;

  const AppButton.cardDanger(
    this.label, {
    super.key,
    this.to,
    this.onTap,
    this.icon,
    this.height = 48,
    this.enabled = true,
  }) : leaving = null,
       kind = AppButtonKind.cardDanger;

  /// Red text on the page colour, for buttons inside a white card.
  const AppButton.pageDanger(
    this.label, {
    super.key,
    this.to,
    this.onTap,
    this.icon,
    this.height = 44,
    this.enabled = true,
  }) : leaving = null,
       kind = AppButtonKind.pageDanger;

  final String label;
  final AppButtonKind kind;
  final String? to;
  final VoidCallback? onTap;
  final AppIcons? icon;
  final double height;
  final bool enabled;

  /// Ends an operation: closes the screens whose path starts with this before
  /// opening [to], so going back does not return into it.
  final String? leaving;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (background, foreground) = switch (kind) {
      _ when !enabled => (colors.neutral, colors.textMuted),
      AppButtonKind.primary => (colors.brand, colors.onBrand),
      AppButtonKind.neutral => (colors.neutral, colors.textPrimary),
      AppButtonKind.card => (colors.card, colors.textPrimary),
      AppButtonKind.cardDanger => (colors.card, colors.critical.text),
      AppButtonKind.pageDanger => (colors.page, colors.critical.text),
      AppButtonKind.soft => (colors.brandSoft, colors.onSelected),
      AppButtonKind.danger => (
        colors.critical.background,
        colors.critical.text,
      ),
    };
    final path = to;
    return TapSurface(
      color: background,
      radius: 14,
      onTap: enabled
          ? onTap ??
                (path == null
                    ? () {}
                    : () => leaving == null
                          ? context.go(path)
                          : context.finish(path, leaving: leaving!))
          : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              if (icon != null) AppIcon(icon!, size: 20, color: foreground),
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: AppText.medium(15, line: 22, color: foreground),
                ),
              ),
              // Keeps the label centred while the icon stays at the edge.
              if (icon != null) const SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Square 44px icon button used in headers and sheets.
class AppIconButton extends StatelessWidget {
  const AppIconButton(
    this.icon, {
    super.key,
    required this.label,
    this.to,
    this.onTap,
    this.kind = AppButtonKind.card,
    this.size = 44,
    this.iconSize = 22,
    this.radius = 13,
  });

  final AppIcons icon;

  /// Read by screen readers.
  final String label;
  final String? to;
  final VoidCallback? onTap;
  final AppButtonKind kind;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (background, foreground) = switch (kind) {
      AppButtonKind.primary => (colors.brand, colors.onBrand),
      AppButtonKind.neutral => (colors.neutral, colors.icon),
      AppButtonKind.card => (colors.card, colors.icon),
      AppButtonKind.cardDanger => (colors.card, colors.critical.text),
      AppButtonKind.pageDanger => (colors.page, colors.critical.text),
      AppButtonKind.soft => (colors.brandSoft, colors.onSelected),
      AppButtonKind.danger => (
        colors.critical.background,
        colors.critical.text,
      ),
    };
    final path = to;
    return Tooltip(
      message: label,
      child: TapSurface(
        color: background,
        radius: radius,
        onTap: onTap ?? (path == null ? () {} : () => context.go(path)),
        child: SizedBox.square(
          dimension: size,
          child: Center(
            child: AppIcon(icon, size: iconSize, color: foreground),
          ),
        ),
      ),
    );
  }
}
