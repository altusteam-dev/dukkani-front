import 'package:flutter/widgets.dart';

import '../invoices/date_filter_sheet.dart';
import '../invoices/invoices_screen.dart';
import 'flows/exchange_flow.dart';
import 'flows/invoice_return_flow.dart';
import 'flows/standalone_return_flow.dart';
import 'screens/cancel_return_sheet.dart';
import 'screens/edit_return_screen.dart';
import 'screens/new_return_screen.dart';
import 'screens/return_batch_screen.dart';
import 'screens/return_condition_screen.dart';
import 'screens/return_correction_review_screen.dart';
import 'screens/return_details_screen.dart';
import 'screens/return_done_screen.dart';
import 'screens/return_options_sheet.dart';
import '../../core/widgets/kit.dart';

final Map<String, WidgetBuilder> returnsRoutes = {
  '/returns': (_) => const InvoicesScreen(section: 2),
  '/returns/exchange/invoice': (_) => const ExchangeFlow(),
  '/returns/exchange/items': (_) => const ExchangeFlow(step: 1),
  '/returns/exchange/settle': (_) => const ExchangeFlow(step: 3),
  '/returns/sale/invoice': (_) => const InvoiceReturnFlow.sale(),
  '/returns/sale/items': (_) => const InvoiceReturnFlow.sale(step: 1),
  '/returns/sale/settle': (_) => const InvoiceReturnFlow.sale(step: 2),
  '/returns/purchase/invoice': (_) => const InvoiceReturnFlow.purchase(),
  '/returns/purchase/items': (_) => const InvoiceReturnFlow.purchase(step: 1),
  '/returns/purchase/settle': (_) => const InvoiceReturnFlow.purchase(step: 2),
  '/returns/standalone': (_) => const StandaloneReturnFlow(),
  '/returns/standalone/settle': (_) => const StandaloneReturnFlow(step: 1),
  '/returns/exchange/replacement': (_) => const ExchangeFlow(step: 2),
  '/returns/exchange/refund': (_) => const ExchangeFlow(step: 3, costs: -1),
  '/returns/exchange/even': (_) => const ExchangeFlow(step: 3, costs: 0),
  '/returns/exchange/debt': (_) => const ExchangeFlow(step: 3, onDebt: true),
  '/returns/batch': (_) => const ReturnBatchScreen(),
  '/returns/condition': (_) => const ReturnConditionScreen(),
  '/returns/correction-review': (_) => const ReturnCorrectionReviewScreen(),
  '/returns/done': (_) => const ReturnDoneScreen(),
  '/returns/new': (_) => const NewReturnScreen(),
  '/returns/details': (_) => const ReturnDetailsScreen(),
  '/returns/edit': (_) => const EditReturnScreen(),
};

final Map<String, WidgetBuilder> returnsSheets = {
  '/returns/filter-date': (_) => const DateFilterSheet(),
  '/returns/filter-type': (_) => const ChoiceFilterSheet(
    title: 'نوع المرتجع',
    minHeight: 509,
    choices: {
      'كل الأنواع': Tone.neutral,
      'مرتجع بيع': Tone.neutral,
      'مرتجع شراء': Tone.neutral,
      'مرتجع مستقل': Tone.caution,
      'استبدال': Tone.positive,
    },
  ),
  '/returns/cancel': (_) => const CancelReturnSheet(),
  '/returns/options': (_) => const ReturnOptionsSheet(),
};
