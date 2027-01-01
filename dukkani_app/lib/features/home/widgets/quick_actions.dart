import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/tap_surface.dart';

/// Manual invoice and dollar rate cards.
class QuickActions extends StatelessWidget {
  const QuickActions({
    super.key,
    required this.usdRate,
    required this.usdRateUpdatedAt,
    required this.onManualInvoice,
    required this.onExchangeRate,
  });

  final String usdRate;
  final String usdRateUpdatedAt;
  final VoidCallback onManualInvoice;
  final VoidCallback onExchangeRate;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Expanded(
            child: _QuickCard(
              onTap: onManualInvoice,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.accentTile,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: AppIcon(
                        AppIcons.receiptPlus,
                        size: 21,
                        color: colors.onAccentTile,
                      ),
                    ),
                    AppIcon(
                      AppIcons.arrowLeft,
                      size: 18,
                      color: colors.icon,
                      opacity: .66,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _FitText(
                      'فاتورة يدوية',
                      AppText.bold(16, line: 26, color: colors.textPrimary),
                    ),
                    _FitText(
                      'إدخال الأصناف يدويًا',
                      AppText.regular(
                        11,
                        line: 19,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _QuickCard(
              onTap: onExchangeRate,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: _FitText(
                        'سعر الدولار الآن',
                        AppText.medium(13, line: 24, color: colors.textPrimary),
                      ),
                    ),
                    AppIcon(
                      AppIcons.exchange,
                      size: 17,
                      color: colors.icon,
                      opacity: .7,
                    ),
                  ],
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    spacing: 4,
                    children: [
                      Text(
                        usdRate,
                        style: AppText.bold(
                          25,
                          line: 34,
                          color: colors.textPrimary,
                        ),
                      ),
                      Text(
                        'ل.س',
                        style: AppText.medium(
                          12,
                          line: 22,
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  spacing: 5,
                  children: [
                    Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: colors.rateDot,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Flexible(
                      child: _FitText(
                        'آخر تحديث  $usdRateUpdatedAt',
                        AppText.regular(
                          11,
                          line: 19,
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({required this.onTap, required this.children});

  final VoidCallback onTap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => TapSurface(
    color: context.colors.card,
    radius: 18,
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 112),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    ),
  );
}

/// One line that shrinks instead of being cut on narrow phones.
class _FitText extends StatelessWidget {
  const _FitText(this.text, this.style);

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Text(text, maxLines: 1, style: style),
  );
}
