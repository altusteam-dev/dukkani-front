import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// Sheet that adds a product picture, or changes one. Closes with whether the
/// product has a picture now.
class PhotoSheet extends StatelessWidget {
  const PhotoSheet({
    super.key,
    required this.title,
    required this.cameraLabel,
    this.removable = false,
  });

  final String title;
  final String cameraLabel;

  /// Shows the row that removes the picture.
  final bool removable;

  @override
  Widget build(BuildContext context) => AppSheet(
    title: title,
    titleSize: 22,
    minHeight: removable ? 322 : 250,
    gap: 8,
    children: [
      _PhotoAction(AppIcons.camera, cameraLabel),
      const Gap(12),
      _PhotoAction(AppIcons.image, 'اختيار من المعرض'),
      if (removable) ...[
        const Gap(12),
        _PhotoAction(AppIcons.trash, 'إزالة الصورة', danger: true),
      ],
    ],
  );
}

class _PhotoAction extends StatelessWidget {
  const _PhotoAction(this.icon, this.label, {this.danger = false});

  final AppIcons icon;
  final String label;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 10,
      borderColor: colors.border,
      onTap: () => Navigator.of(context).pop<Object?>(!danger),
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsetsDirectional.only(start: 12, end: 10),
        child: Row(
          children: [
            IconTile(
              icon,
              size: 36,
              iconSize: 22,
              radius: 8,
              color: danger ? colors.danger.background : colors.brandSoft,
              iconColor: danger ? colors.danger.text : colors.icon,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                label,
                style: AppText.medium(
                  15,
                  line: 24,
                  color: danger ? colors.danger.text : colors.textPrimary,
                ),
              ),
            ),
            if (!danger)
              AppIcon(AppIcons.chevronLeft, size: 18, color: colors.icon),
          ],
        ),
      ),
    );
  }
}
