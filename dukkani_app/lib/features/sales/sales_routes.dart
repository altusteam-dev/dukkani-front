import 'package:flutter/widgets.dart';

import '../invoices/date_filter_sheet.dart';
import '../invoices/invoices_screen.dart';
import 'screens/cancel_sale_sheet.dart';
import 'screens/edit_sale_screen.dart';
import 'screens/held_invoices_screen.dart';
import 'screens/invoice_pdf_screen.dart';
import 'screens/remove_sale_screen.dart';
import 'screens/sale_correction_review_screen.dart';
import 'screens/sale_edit_blocked_screen.dart';
import 'screens/sale_invoice_screen.dart';
import 'screens/sale_options_sheet.dart';
import '../../core/widgets/kit.dart';

final Map<String, WidgetBuilder> salesRoutes = {
  '/sales': (_) => const InvoicesScreen(),
  '/sales/held': (_) => const HeldInvoicesScreen(),
  '/sales/correction-review': (_) => const SaleCorrectionReviewScreen(),
  '/sales/remove': (_) => const RemoveSaleScreen(),
  '/sales/invoice-pdf': (_) => const InvoicePdfScreen(),
  '/sales/invoice': (_) => const SaleInvoiceScreen(),
  '/sales/edit': (_) => const EditSaleScreen(),
  '/sales/edit-blocked': (_) => const SaleEditBlockedScreen(),
};

final Map<String, WidgetBuilder> salesSheets = {
  '/sales/filter-date': (_) => const DateFilterSheet(),
  '/sales/filter-status': (_) => const ChoiceFilterSheet(
    title: 'حالة الدفع',
    minHeight: 445,
    choices: {
      'كل الحالات': Tone.neutral,
      'مدفوع': Tone.positive,
      'جزئي': Tone.caution,
      'دين': Tone.critical,
    },
  ),
  '/sales/cancel': (_) => const CancelSaleSheet(),
  '/sales/options': (_) => const SaleOptionsSheet(),
};
