import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/payment_inputs.dart';
import '../../../data/shop.dart';

/// تسديد مستحق فاتورة (05.05).
class PayPurchaseDueScreen extends StatefulWidget {
  const PayPurchaseDueScreen({super.key});

  @override
  State<PayPurchaseDueScreen> createState() => _PayPurchaseDueScreenState();
}

class _PayPurchaseDueScreenState extends State<PayPurchaseDueScreen>
    with Inputs, PaymentInputs {
  final Purchase _purchase = shop.purchase;

  @override
  void initState() {
    super.initState();
    input('amount', _purchase.due);
  }

  @override
  Widget build(BuildContext context) {
    final due = _purchase.due;
    // Dollars are rounded to cents, so they may pass the amount by a little.
    final paying = (amount - due).abs() < 1 ? due : amount;
    return AppPage(
      title: 'تسديد المستحق',
      titleSize: 26,
      action: AppButton(
        'تأكيد التسديد',
        enabled: paying > 0 && paying <= due,
        onTap: () {
          shop.payPurchase(_purchase, paying, account);
          showNote(context, 'سُجّل تسديد ${pounds(paying)}');
          context.go('/purchases/invoice');
        },
      ),
      children: [
        SummaryCard(
          SummaryData(
            'فاتورة شراء #${_purchase.number}',
            pounds(due),
            '${_purchase.title} · المبلغ المتبقي',
          ),
          large: true,
        ),
        const Gap(20),
        AppField(
          bordered: true,
          label: inDollars ? 'مبلغ التسديد بالدولار' : 'مبلغ التسديد',
          controller: input('amount'),
          height: 48,
          dense: true,
          number: true,
        ),
        const Gap(15),
        paymentPickers(),
        const Gap(25),
        const SectionTitle('بعد التسديد'),
        const Gap(8),
        DetailsCard([
          RowData('المستحق قبل التسديد', value: pounds(due)),
          RowData('التسديد الحالي', value: amountLabel(paying)),
          RowData(
            'المستحق المتبقي',
            value: pounds(paying > due ? 0 : due - paying),
            tone: paying >= due ? Tone.neutral : Tone.critical,
          ),
        ]),
        const Gap(35),
        const InfoNote(
          'التسديد لا يضيف أي كمية جديدة للمخزون.',
          tone: Tone.caution,
          size: 12,
          minHeight: 52,
        ),
      ],
    );
  }
}
