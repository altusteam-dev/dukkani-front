import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إعادة فتح يوم العمل (09.43).
class ReopenWorkDayScreen extends StatefulWidget {
  const ReopenWorkDayScreen({super.key});

  @override
  State<ReopenWorkDayScreen> createState() => _ReopenWorkDayScreenState();
}

class _ReopenWorkDayScreenState extends State<ReopenWorkDayScreen> with Inputs {
  final DateTime _day = dayOf(
    shop.opened<DateTime>() ?? now().subtract(const Duration(days: 1)),
  );

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إعادة فتح يوم العمل',
    action: AppButton(
      'تأكيد إعادة الفتح',
      enabled: has('reason'),
      onTap: () {
        shop.reopenedDays.value = [...shop.reopenedDays.value, _day];
        showNote(context, 'أعيد فتح ${_day.named}');
        context.go('/inventory/work-days');
      },
    ),
    children: [
      ListRow(RowData('اليوم المحدد', value: _day.numeric)),
      const Gap(8),
      const InfoNote(
        'يعاد احتساب الترحيل والتقارير وأثر التصحيح على الجرد اللاحق.',
        tone: Tone.caution,
        minHeight: 64,
      ),
      const Gap(12),
      AppField(
        label: 'سبب إعادة الفتح',
        hint: 'أدخل القيمة',
        height: 86,
        controller: input('reason'),
      ),
    ],
  );
}
