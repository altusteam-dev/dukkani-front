import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إلغاء المصروف (09.20).
class CancelExpenseScreen extends StatefulWidget {
  const CancelExpenseScreen({super.key});

  @override
  State<CancelExpenseScreen> createState() => _CancelExpenseScreenState();
}

class _CancelExpenseScreenState extends State<CancelExpenseScreen> with Inputs {
  final Expense _expense = shop.expense;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إلغاء المصروف',
    action: AppButton.danger(
      'تأكيد الإلغاء',
      enabled: !_expense.cancelled,
      onTap: () {
        shop.updateExpense(_expense.copyWith(cancelled: true));
        showNote(context, 'ألغي المصروف ${_expense.id}');
        context.go('/expenses');
      },
    ),
    children: [
      SummaryCard(
        SummaryData(
          'المصروف المحدد',
          pounds(_expense.amount),
          '${_expense.name} · ${_expense.id}',
        ),
        icon: AppIcons.settings,
        tone: Tone.critical,
      ),
      const Gap(12),
      const InfoNote(
        'سيعكس النظام أثر المصروف المالي والتشغيلي مع الاحتفاظ بالسجل الأصلي.',
        tone: Tone.caution,
        minHeight: 86,
      ),
      const Gap(12),
      AppField(
        label: 'سبب الإلغاء',
        hint: 'أدخل القيمة',
        height: 86,
        controller: input('reason'),
      ),
    ],
  );
}
