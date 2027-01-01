import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/tap_surface.dart';

/// Shop card with the barcode sale action.
class SalesCard extends StatelessWidget {
  const SalesCard({
    super.key,
    required this.greeting,
    required this.shopName,
    required this.onScan,
  });

  final String greeting;
  final String shopName;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 13),
      decoration: BoxDecoration(
        color: colors.hero,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.regular(
                    14,
                    line: 24,
                    color: colors.heroGreeting,
                  ),
                ),
                Text(
                  shopName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.bold(26, line: 39, color: colors.textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          _ScanAction(onTap: onScan),
        ],
      ),
    );
  }
}

class _ScanAction extends StatelessWidget {
  const _ScanAction({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.heroAction,
      radius: 15,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 10, 10),
        child: Row(
          children: [
            SizedBox(
              width: 45,
              child: Center(
                child: AppIcon(
                  AppIcons.barcodeScan,
                  size: 30,
                  color: colors.onHeroAction,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'مسح الباركود',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.bold(
                      18,
                      line: 28,
                      color: colors.onHeroAction,
                    ),
                  ),
                  Text(
                    'ابدأ عملية بيع جديدة',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.regular(
                      12,
                      line: 24,
                      color: colors.onHeroActionMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AppIcon(AppIcons.chevronLeft, size: 18, color: colors.onHeroAction),
          ],
        ),
      ),
    );
  }
}
