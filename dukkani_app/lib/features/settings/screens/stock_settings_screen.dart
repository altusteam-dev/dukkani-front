import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../../data/settings_form.dart';
import '../../../core/remembered.dart';

/// إعدادات المخزون (10.06).
class StockSettingsScreen extends StatefulWidget {
  const StockSettingsScreen({super.key});

  @override
  State<StockSettingsScreen> createState() => _StockSettingsScreenState();
}

class _StockSettingsScreenState extends State<StockSettingsScreen>
    with Inputs, SettingsForm {
  void _save() {
    if (has('minimum')) change('stock.minimum', number('minimum'));
    if (number('days') > 0) change('stock.expiryDays', number('days'));
    saveSettings();
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إعدادات المخزون',
    action: AppButton('حفظ الإعدادات', onTap: _save),
    children: [
      AppField(
        label: 'الحد الأدنى الافتراضي',
        controller: input('minimum', recall<num>('stock.minimum', 5)),
        number: true,
      ),
      const Gap(12),
      AppField(
        label: 'تنبيه قرب انتهاء الصلاحية',
        controller: input('days', '${shop.expiryNotice} يوماً'),
      ),
      const Gap(12),
      const SectionTitle('سياسة المخزون الناقص', line: 34, bold: true),
      const Gap(6),
      ChoiceGroup(
        const [Choice('سماح مع تحذير'), Choice('منع البيع')],
        selected: setting('stock.policy', 0),
        onChanged: (index) => change('stock.policy', index),
      ),
      const Gap(12),
      const InfoNote(
        'عند السماح بالمخزون السالب، تتطلب عملية البيع تحذيراً وتأكيداً من المالك.',
        minHeight: 86,
      ),
      const Gap(12),
      const InfoNote('تتبع الدفعات يضبط لكل منتج بصورة مستقلة.', minHeight: 64),
    ],
  );
}
