import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل المصروف (09.26).
class ExpenseDetailsScreen extends StatelessWidget {
  const ExpenseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expense = context.shop.expense;
    return AppPage(
      title: 'تفاصيل المصروف',
      action: AppButton(
        'تعديل المصروف',
        enabled: !expense.cancelled,
        to: '/expenses/edit',
      ),
      children: [
        SummaryCard(
          SummaryData(
            expense.cancelled ? '${expense.name} · ملغى' : expense.name,
            pounds(expense.amount),
            '${expense.personal ? 'مصروف شخصي' : 'مصروف محل'} · ${expense.id}',
          ),
          icon: AppIcons.settings,
        ),
        const Gap(12),
        RowList([
          RowData('التصنيف', value: expense.category),
          RowData('التاريخ', value: expense.time.numeric),
          RowData('وسيلة الدفع', value: expense.method),
          RowData('مصدر الأموال', value: expense.source),
          RowData(
            'الأثر التشغيلي',
            value: signed(
              expense.personal || expense.cancelled ? 0 : -expense.amount,
              as: pounds,
            ),
          ),
        ]),
        const Gap(8),
        if (expense.note.isNotEmpty) ...[
          InfoNote(expense.note, minHeight: 64),
          const Gap(12),
        ],
        if (!expense.cancelled)
          const AppButton.danger(
            'إلغاء المصروف',
            height: 48,
            to: '/expenses/cancel',
          ),
      ],
    );
  }
}
