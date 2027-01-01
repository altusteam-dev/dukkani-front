import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/remembered.dart';
import '../../../data/rate_form.dart';
import '../../../data/shop.dart';

/// العملات وسعر الصرف (10.04)، ومعها السعر اليدوي (10.05) في مكانه.
class CurrencySettingsScreen extends StatefulWidget {
  const CurrencySettingsScreen({super.key, this.manual = false});

  /// Opens with the rate set by hand.
  final bool manual;

  @override
  State<CurrencySettingsScreen> createState() => _CurrencySettingsScreenState();
}

class _CurrencySettingsScreenState extends State<CurrencySettingsScreen>
    with Inputs, RateForm {
  bool _dollars = recall('sale.dollars', true);

  @override
  bool get opensManual => widget.manual;

  void _save() {
    remember('sale.dollars', _dollars);
    saveRate();
    showNote(context, 'حُفظت الإعدادات');
    context.go('/settings');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'العملات وسعر الصرف',
    action: AppButton('حفظ الإعدادات', enabled: canSave, onTap: _save),
    children: [
      const SectionTitle('وضع الاستلام', line: 34, bold: true),
      const Gap(6),
      ChoiceGroup(
        const [Choice('الليرة فقط'), Choice('الليرة والدولار')],
        selected: _dollars ? 1 : 0,
        onChanged: (index) => setState(() => _dollars = index == 1),
      ),
      const Gap(12),
      InPlace(value: _dollars, child: _dollars ? _rate() : null),
    ],
  );

  Widget _rate() => Stacked([
    SummaryCard(
      SummaryData(
        'سعر الدولار المعتمد',
        '${rateText(context.shop.rate.value.value)} ل.س',
        '${manual ? 'يدوي' : 'Liraty'} · آخر تحديث $updated',
      ),
      icon: AppIcons.settings,
    ),
    const Gap(12),
    const FieldLabel('طريقة تحديد السعر', line: 28),
    const Gap(6),
    ChoiceGroup(
      const [Choice('تلقائي'), Choice('يدوي')],
      selected: manual ? 1 : 0,
      onChanged: (index) => setState(() => manual = index == 1),
    ),
    const Gap(12),
    InPlace(
      value: manual,
      child: manual
          ? Stacked([
              AppField(
                label: 'ليرة سورية لكل دولار',
                controller: input('rate'),
                number: true,
              ),
              const Gap(12),
              const InfoNote(
                'يبقى السعر اليدوي ثابتاً حتى يغيره المالك، ولا يستبدله التحديث التلقائي.',
                minHeight: 86,
              ),
            ])
          : Stacked([
              AppButton.card(
                updating ? 'جارٍ التحديث…' : 'تحديث السعر الآن',
                onTap: updateNow,
              ),
              const Gap(12),
              const InfoNote(
                'عند انقطاع الاتصال يستخدم آخر سعر صالح. لا يغير السعر الجديد الفواتير المعتمدة.',
                minHeight: 86,
              ),
            ]),
    ),
  ]);
}
