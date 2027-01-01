import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/expense_scope.dart';
import '../../../data/shop.dart';
import '../../reports/widgets/shop_period_field.dart';
import '../expense_filter.dart';

/// المصروفات: مصروفات المحل (09.17) والشخصية (09.18) في صفحة واحدة.
class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key, this.personal = false});

  /// Opens on the personal expenses.
  final bool personal;

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> with Inputs {
  ExpenseFilter _filter = ExpenseFilter.none;

  @override
  void initState() {
    super.initState();
    if (widget.personal) personalExpenses.value = true;
  }

  @override
  void dispose() {
    personalExpenses.value = false;
    super.dispose();
  }

  Future<void> _pickFilter() async {
    final filter = await Navigator.of(context)
        .pushNamed<Object?>('/expenses/filter', arguments: _filter);
    if (filter is! ExpenseFilter || !mounted) return;
    setState(() => _filter = filter);
    if (filter.kind != 0) personalExpenses.value = filter.kind == 2;
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: personalExpenses,
    builder: (context, personal, _) {
      final shop = context.shop;
      final search = input('search');
      final expenses = [
        for (final item in shop.expensesOf(personal: personal))
          if (shop.period.contains(item.time) &&
              _filter.shows(item) &&
              found(search.text, [item.name, item.category, item.id]))
            item,
      ];
      final total = expenses.fold<num>(0, (sum, item) => sum + item.amount);
      return AppPage(
        title: 'المصروفات',
        action: AppButton(
          'مصروف جديد',
          to: personal ? '/expenses/add-personal' : '/expenses/add',
        ),
        children: [
          ChoiceGroup(
            const [Choice('مصروفات المحل'), Choice('شخصية')],
            selected: personal ? 1 : 0,
            onChanged: (index) => personalExpenses.value = index == 1,
          ),
          const Gap(12),
          const ShopPeriodField(),
          const Gap(12),
          InPlace(
            value: personal,
            child: SummaryCard(
              SummaryData(
                personal ? 'إجمالي المصروفات الشخصية' : 'إجمالي مصروفات المحل',
                pounds(total),
                expenses.length == 1
                    ? 'مصروف واحد'
                    : counted(expenses.length, 'مصروفاً', 'مصروفات'),
              ),
              icon: AppIcons.settings,
            ),
          ),
          const Gap(12),
          SearchField('ابحث عن مصروف', controller: search),
          const Gap(12),
          AppButton.card(
            _filter.isOn ? 'تصفية المصروفات · مفعّلة' : 'تصفية المصروفات',
            onTap: _pickFilter,
          ),
          const Gap(12),
          InPlace(
            value: personal,
            child: expenses.isEmpty
                ? const BodyText(
                    'لا توجد مصروفات مطابقة',
                    center: true,
                    line: 48,
                  )
                : RowList([
                    for (final item in expenses)
                      RowData(
                        item.name,
                        subtitle:
                            '${item.category} · '
                            '${personal ? item.source : item.method}',
                        value: money(item.amount),
                        onTap: () {
                          shop.open(item);
                          context.go('/expenses/details');
                        },
                      ),
                  ], height: 66),
          ),
        ],
      );
    },
  );
}
