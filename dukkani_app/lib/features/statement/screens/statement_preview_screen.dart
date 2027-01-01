import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../shop/data/shop_store.dart';
import '../statement.dart';

/// معاينة كشف الحساب (90.116). Opens with the [Statement] to share.
class StatementPreviewScreen extends StatelessWidget {
  const StatementPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final statement = switch (ModalRoute.of(context)?.settings.arguments) {
      final Statement statement => statement,
      _ => Statement(shop.debtor),
    };
    return AppPage(
      title: 'معاينة كشف الحساب',
      action: AppButton(
        'مشاركة PDF',
        onTap: () => showLater(context, 'مشاركة PDF'),
      ),
      children: [
        SummaryCard(
          SummaryData(shopStore.value.name, 'كشف حساب', statement.debtor.name),
        ),
        const Gap(12),
        RowList(
          [
            RowData('الرصيد الافتتاحي', value: money(statement.opening)),
            RowData(
              'ديون جديدة',
              value: signed(statement.sum(Statement.debts)),
            ),
            RowData(
              'تسديدات',
              value: signed(statement.sum(const [LedgerKind.payment])),
            ),
            RowData(
              'مرتجعات',
              value: signed(statement.sum(const [LedgerKind.saleReturn])),
            ),
            RowData(
              'إعفاءات',
              value: signed(statement.sum(const [LedgerKind.waiver])),
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        SummaryCard(SummaryData('الرصيد النهائي', pounds(statement.balance))),
      ],
    );
  }
}
