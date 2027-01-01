import 'package:flutter/widgets.dart';

import '../invoices/date_filter_sheet.dart';
import '../invoices/invoices_screen.dart';
import 'flows/purchase_flow.dart';
import 'screens/cancel_purchase_sheet.dart';
import 'screens/edit_purchase_screen.dart';
import 'screens/pay_purchase_due_screen.dart';
import 'screens/purchase_correction_review_screen.dart';
import 'screens/purchase_cost_change_screen.dart';
import 'screens/purchase_done_screen.dart';
import 'screens/purchase_dues_screen.dart';
import 'screens/purchase_invoice_screen.dart';
import 'screens/purchase_options_sheet.dart';
import 'screens/purchase_payment_details_screen.dart';
import 'screens/purchase_payments_screen.dart';
import 'screens/purchase_pick_product_screen.dart';
import 'widgets/purchase_line_sheet.dart';
import '../../core/widgets/kit.dart';

final Map<String, WidgetBuilder> purchasesRoutes = {
  '/purchases': (_) => const InvoicesScreen(section: 1),
  '/purchases/dues': (_) => const PurchaseDuesScreen(),
  '/purchases/pay-due': (_) => const PayPurchaseDueScreen(),
  '/purchases/edit': (_) => const EditPurchaseScreen(),
  '/purchases/correction-review': (_) => const PurchaseCorrectionReviewScreen(),
  '/purchases/payments': (_) => const PurchasePaymentsScreen(),
  '/purchases/cost-change': (_) => const PurchaseCostChangeScreen(),
  '/purchases/done': (_) => const PurchaseDoneScreen(),
  '/purchases/new': (_) => const PurchaseFlow(),
  '/purchases/pick-product': (_) => const PurchasePickProductScreen(),
  '/purchases/items': (_) => const PurchaseFlow(filled: true),
  '/purchases/payment': (_) => const PurchaseFlow(filled: true, step: 1),
  '/purchases/invoice': (_) => const PurchaseInvoiceScreen(),
  '/purchases/payment-details': (_) => const PurchasePaymentDetailsScreen(),
};

final Map<String, WidgetBuilder> purchasesSheets = {
  '/purchases/filter-date': (_) => const DateFilterSheet(),
  '/purchases/filter-status': (_) => const ChoiceFilterSheet(
    title: 'حالة الدفع',
    minHeight: 445,
    choices: {
      'كل الحالات': Tone.neutral,
      'مدفوع': Tone.positive,
      'جزئي': Tone.caution,
      'آجل': Tone.critical,
    },
  ),
  '/purchases/cancel': (_) => const CancelPurchaseSheet(),
  '/purchases/add-item': (_) => const PurchaseLineSheet(title: 'إضافة بند'),
  '/purchases/edit-item': (_) => const PurchaseLineSheet(title: 'تعديل بند'),
  '/purchases/options': (_) => const PurchaseOptionsSheet(),
};
