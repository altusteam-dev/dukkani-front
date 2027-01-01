import 'package:flutter/widgets.dart';

import 'debtor_screens.dart';
import 'lookup_screens.dart';
import 'models/sale_models.dart';
import 'payment_screens.dart';
import 'review_screens.dart';
import 'sale_sheets.dart';
import 'scan_screen.dart';
import 'success_screen.dart';

final Map<String, WidgetBuilder> saleRoutes = {
  '/sale/scan': (_) => const ScanScreen(),
  '/sale/lookup': (_) => const LookupScreen(),
  '/sale/find-barcode': (_) => const LookupScreen(pick: true),
  '/sale/search-results': (_) => const SearchResultsScreen(),
  '/sale/review': (_) => const ReviewScreen(),
  '/sale/discount': (_) => const DiscountScreen(),
  '/sale/checkout': (_) => const CheckoutScreen(),
  '/sale/checkout/dollar': (_) => const CheckoutScreen(dollars: true),
  '/sale/checkout/sham-cash': (_) => const CheckoutScreen(shamCash: true),
  '/sale/checkout/split': (_) => const CheckoutScreen(split: true),
  '/sale/checkout/debt': (_) => const CheckoutScreen(type: SaleType.debt),
  '/sale/checkout/partial': (_) => const CheckoutScreen(type: SaleType.partial),
  '/sale/tip': (_) => const TipScreen(),
  '/sale/debtor': (_) => const PickDebtorScreen(),
  '/sale/debtor/new': (_) => const NewDebtorScreen(),
  '/sale/success': (_) => const SaleSuccessScreen(),
  '/sale/success/debt': (_) => const SaleSuccessScreen(),
  '/sale/success/partial': (_) => const SaleSuccessScreen(),
  '/sale/success/dollar': (_) => const SaleSuccessScreen(),
  // The app shows these by itself when the sale calls for them.
  '/sale/no-change': (_) => const NoChangeScreen(),
  '/sale/draft-prices': (_) => const DraftPricesScreen(),
  '/sale/blocked': (_) => const SaleBlockedScreen(),
};

final Map<String, WidgetBuilder> saleSheets = {
  '/sale/enter-barcode': (_) => const EnterBarcodeSheet(),
  '/sale/find-barcode/enter': (_) => const EnterBarcodeSheet(pick: true),
  '/sale/unknown-barcode': (_) => const UnknownBarcodeSheet(),
  '/sale/edit-item': (_) => const EditItemSheet(),
  '/sale/options': (_) => const InvoiceOptionsSheet(),
  '/sale/cancel-draft': (_) => const CancelDraftSheet(),
  // Shown by the app itself, like the screens above.
  '/sale/low-stock': (_) => const LowStockSheet(),
  '/sale/expiry-warning': (_) => const ExpiryWarningSheet(),
};
