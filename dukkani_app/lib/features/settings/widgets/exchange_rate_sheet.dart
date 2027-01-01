import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/rate_form.dart';
import '../../../data/shop.dart';

/// سعر الصرف: التلقائي (09.01) واليدوي (09.02) في صفحة واحدة.
class ExchangeRateSheet extends StatefulWidget {
  const ExchangeRateSheet({super.key, this.manual = false});

  /// Side shown first.
  final bool manual;

  @override
  State<ExchangeRateSheet> createState() => _ExchangeRateSheetState();
}

class _ExchangeRateSheetState extends State<ExchangeRateSheet>
    with Inputs, RateForm {
  @override
  bool get opensManual => widget.manual;

  void _save() {
    final changed = manual != shop.rate.value.manual || manual;
    saveRate();
    if (changed) showNote(context, 'حُفظ سعر الصرف');
    context.back();
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'سعر الصرف',
    titleSize: 25,
    gap: 8,
    action: AppButton('حفظ الإعدادات', enabled: canSave, onTap: _save),
    children: [
      _CurrentRate(
        rateText(context.shop.rate.value.value),
        'آخر تحديث: $updated · ${manual ? 'يدوي' : 'Liraty'}',
      ),
      const Gap(10),
      const SectionTitle('طريقة تحديد السعر', size: 16, line: 28, bold: true),
      const Gap(4),
      SlidingTabs(
        labels: const ['تلقائي', 'يدوي'],
        initial: manual ? 1 : 0,
        gap: 19,
        onChanged: (index) => setState(() => manual = index == 1),
        children: [_automatic(), _byHand(context)],
      ),
    ],
  );

  Widget _automatic() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppButton.card(
        updating ? 'جارٍ التحديث…' : 'تحديث السعر الآن',
        icon: AppIcons.refresh,
        height: 52,
        onTap: updateNow,
      ),
      const Gap(8),
      const BodyText('يُحدّث كل ساعة عند توفر الإنترنت.', size: 12, line: 21),
      const BodyText('عند الانقطاع يُستخدم آخر سعر صالح.', size: 12, line: 21),
    ],
  );

  Widget _byHand(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppField(
        controller: input('rate'),
        number: true,
        height: 52,
        bordered: true,
        trailing: Text(
          'ل.س / \$1',
          style: AppText.regular(13, line: 24, color: context.colors.textMuted),
        ),
      ),
      const Gap(8),
      const BodyText(
        'يبقى السعر ثابتاً حتى تعدّله يدوياً.',
        size: 12,
        line: 42,
      ),
    ],
  );
}

class _CurrentRate extends StatelessWidget {
  const _CurrentRate(this.rate, this.updated);

  final String rate;

  final String updated;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final small = AppText.regular(13, line: 24, color: colors.onSummary);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 7),
      decoration: BoxDecoration(
        color: colors.summary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('سعر الدولار المعتمد', style: small),
                    Text.rich(
                      TextSpan(
                        text: rate,
                        style: AppText.bold(
                          30,
                          line: 43,
                          color: colors.summaryValue,
                        ),
                        children: [TextSpan(text: '  ل.س', style: small)],
                      ),
                    ),
                  ],
                ),
              ),
              IconTile(
                AppIcons.exchange,
                size: 46,
                iconSize: 24,
                color: colors.summaryTile,
              ),
            ],
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            layoutBuilder: (current, previous) => Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [...previous, ?current],
            ),
            child: Text(
              updated,
              key: ValueKey(updated),
              style: AppText.regular(12, line: 22, color: colors.onSummary),
            ),
          ),
        ],
      ),
    );
  }
}
