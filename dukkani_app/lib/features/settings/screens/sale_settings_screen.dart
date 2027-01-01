import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/settings_form.dart';

/// إعدادات البيع (10.02).
class SaleSettingsScreen extends StatefulWidget {
  const SaleSettingsScreen({super.key});

  @override
  State<SaleSettingsScreen> createState() => _SaleSettingsScreenState();
}

class _SaleSettingsScreenState extends State<SaleSettingsScreen>
    with SettingsForm {
  bool get _noMethod =>
      !setting('sale.cash', true) && !setting('sale.sham', true);

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إعدادات البيع',
    action: AppButton(
      'حفظ الإعدادات',
      enabled: !_noMethod,
      onTap: saveSettings,
    ),
    children: [
      toggle('sale.debt', 'البيع بالدين'),
      const Gap(8),
      toggle('sale.partial', 'البيع بالدين الجزئي'),
      const Gap(8),
      toggle('sale.price', 'تعديل سعر البند'),
      const Gap(8),
      toggle('sale.discount', 'السماح بالخصومات'),
      const Gap(8),
      const SectionTitle('وسائل الدفع', line: 34, bold: true),
      const Gap(6),
      toggle('sale.cash', 'الدفع النقدي'),
      const Gap(8),
      toggle('sale.sham', 'شام كاش'),
      const Gap(8),
      InPlace(
        value: _noMethod,
        child: _noMethod
            ? const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: InfoNote(
                  'يلزم تفعيل وسيلة دفع واحدة على الأقل.',
                  tone: Tone.caution,
                ),
              )
            : null,
      ),
      const SectionTitle('المقبوض والباقي', line: 34, bold: true),
      const Gap(6),
      toggle('sale.tip', 'إتاحة تسجيل إكرامية'),
      const Gap(8),
      const InfoNote(
        'يعاد الباقي بنفس العملة المدفوعة. تسجل الإكرامية بصورة مستقلة عن المبيعات.',
        minHeight: 86,
      ),
    ],
  );
}
