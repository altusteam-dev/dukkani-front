import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// Optional picture of a product, at the top of its form.
class ProductPhotoField extends StatelessWidget {
  const ProductPhotoField(this.photo, {super.key});

  /// Whether the product has a picture. The form owns it.
  final ValueNotifier<bool> photo;

  /// Opens the sheet that adds or changes the picture.
  static Future<void> choose(
    BuildContext context,
    ValueNotifier<bool> photo,
  ) async {
    final result = await Navigator.of(context).pushNamed<Object?>(
      photo.value ? '/products/photo-options' : '/products/photo-source',
    );
    if (result is bool && context.mounted) photo.value = result;
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: photo,
    builder: (context, hasPhoto, _) => _build(context, hasPhoto),
  );

  Widget _build(BuildContext context, bool hasPhoto) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 12,
      borderColor: colors.border,
      onTap: () => choose(context, photo),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 13, 5, 13),
        child: Row(
          children: [
            Container(
              width: 76,
              height: 76,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: hasPhoto ? colors.neutral : colors.page,
                borderRadius: BorderRadius.circular(10),
                border: hasPhoto ? null : Border.all(color: colors.sheetHandle),
              ),
              child: hasPhoto
                  ? const AppArtwork(AppArt.productSample, width: 52)
                  : const _EmptyPhoto(),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'صورة المنتج',
                    style: AppText.medium(
                      17,
                      line: 27,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    hasPhoto ? 'تمت إضافة الصورة' : 'اختيارية',
                    style: AppText.regular(
                      13,
                      line: 20,
                      color: colors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    hasPhoto ? 'تغيير الصورة' : '+ إضافة صورة',
                    style: AppText.medium(
                      14,
                      line: 24,
                      color: colors.warning.text,
                    ),
                  ),
                ],
              ),
            ),
            if (hasPhoto)
              Tooltip(
                message: 'إزالة الصورة',
                child: InkWell(
                  onTap: () => photo.value = false,
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox.square(
                    dimension: 44,
                    child: Center(
                      child: AppIcon(
                        AppIcons.trash,
                        size: 20,
                        color: colors.critical.text,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _EmptyPhoto extends StatelessWidget {
  const _EmptyPhoto();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Stack(
      alignment: Alignment.center,
      children: [
        AppIcon(AppIcons.image, size: 34, color: colors.textMuted),
        Align(
          alignment: const Alignment(-.1, .75),
          child: Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.brand,
              shape: BoxShape.circle,
            ),
            child: AppIcon(AppIcons.plus, size: 14, color: colors.onBrand),
          ),
        ),
      ],
    );
  }
}
