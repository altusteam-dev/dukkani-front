import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../inventory/data/count_settings.dart';
import '../../../core/remembered.dart';
import '../../../data/shop.dart';

/// الدوام والجرد (10.07).
class WorkDaySettingsScreen extends StatefulWidget {
  const WorkDaySettingsScreen({super.key});

  @override
  State<WorkDaySettingsScreen> createState() => _WorkDaySettingsScreenState();
}

class _WorkDaySettingsScreenState extends State<WorkDaySettingsScreen>
    with Inputs {
  bool _cash = countSettings.value.cash;
  bool _products = countSettings.value.products;

  void _save() {
    countSettings.value = (cash: _cash, products: _products);
    for (final name in ['day.open', 'day.close']) {
      if (_time(text(name)) case final time?) remember(name, time);
    }
    showNote(context, 'حُفظت الإعدادات');
    context.back();
  }

  /// [text] as 08:00. Null when it isn't a time.
  static String? _time(String text) {
    final parts = text.split(':').map(amountIn).toList();
    final minutes = parts.length > 1 ? parts[1] : 0;
    if (text.isEmpty || parts.first > 23 || minutes > 59) return null;
    return '${'${parts.first}'.padLeft(2, '0')}:'
        '${'$minutes'.padLeft(2, '0')}';
  }

  /// Two hours after the shop closes.
  String get _end {
    final close = _time(text('day.close')) ?? shop.workHours.$2;
    final hour = (amountIn(close.split(':').first) + 2) % 24;
    return '${'$hour'.padLeft(2, '0')}:${close.split(':').last}';
  }

  bool get _valid =>
      _time(text('day.open')) != null && _time(text('day.close')) != null;

  @override
  Widget build(BuildContext context) {
    input('day.open', shop.workHours.$1);
    input('day.close', shop.workHours.$2);
    return AppPage(
      title: 'الدوام والجرد',
      action: AppButton('حفظ الإعدادات', enabled: _valid, onTap: _save),
      children: [
        AppField(label: 'بداية الدوام', controller: input('day.open')),
        const Gap(12),
        AppField(label: 'نهاية الدوام', controller: input('day.close')),
        const Gap(12),
        ListRow(
          RowData(
            'نهاية دورة يوم العمل',
            subtitle: 'بعد ساعتين من نهاية الدوام',
            value: _end,
          ),
          height: 66,
        ),
        const Gap(8),
        SectionTitle('إعدادات الجرد', line: 34, bold: true),
        const Gap(6),
        SwitchRow(
          'تفعيل جرد الصندوق',
          value: _cash,
          onChanged: (on) => _cash = on,
        ),
        const Gap(8),
        SwitchRow(
          'تفعيل جرد المنتجات',
          value: _products,
          onChanged: (on) => _products = on,
        ),
        const Gap(8),
        InfoNote(
          'تعطيل الجرد لا يوقف المبيعات أو الحركات المالية والمخزنية.',
          minHeight: 64,
        ),
      ],
    );
  }
}
