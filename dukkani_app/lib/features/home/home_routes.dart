import 'package:flutter/widgets.dart';

import '../../core/navigation/app_navigation.dart';
import '../../data/shop.dart';
import '../notifications/data/unread_store.dart';
import '../shop/data/shop_store.dart';
import '../shop/demo/shop_demo.dart';
import 'home_screen.dart';
import 'models/home_data.dart';

InvoiceSummary _summary(Sale sale) => InvoiceSummary(
  number: '${sale.number}',
  customer: sale.title,
  time: daysAgo(sale.time) == 0 ? sale.time.clock12 : sale.time.named,
  amount: money(sale.total),
  status: switch (sale.status) {
    PayStatus.paid => PaymentStatus.paid,
    PayStatus.partial => PaymentStatus.partial,
    PayStatus.debt => PaymentStatus.debt,
  },
);

HomeData _data(Shop shop) {
  final owner = shopStore.value.owner;
  final name = shopStore.value.name;
  final rate = shop.rate.value;
  return HomeData(
    greeting: owner.isEmpty ? 'مـرحـبًـا' : 'مـرحـبًـا  ، $owner',
    // The design stretches the sample name.
    shopName: name == shopDemo.name ? 'محل الـنمر' : name,
    dateLabel: now().full,
    hasUnreadNotifications: unreadNotifications.value,
    usdRate: rateText(rate.value),
    usdRateUpdatedAt: daysAgo(rate.updatedAt) == 0
        ? rate.updatedAt.clock24
        : rate.updatedAt.named,
    latestInvoices: [
      for (final sale in shop.sales.value)
        if (!sale.cancelled) _summary(sale),
    ],
  );
}

final Map<String, WidgetBuilder> homeRoutes = {
  '/': (context) => HomeScreen(
    data: _data(context.shop),
    onTabSelected: context.openTab,
    onInvoiceTap: (invoice) {
      shop.open(
        shop.sales.value.firstWhere((s) => '${s.number}' == invoice.number),
      );
      context.go('/sales/invoice');
    },
    onAction: (action) => context.go(switch (action) {
      HomeAction.notifications => '/notifications',
      HomeAction.scanBarcode => '/sale/scan',
      HomeAction.exchangeRate => '/settings/exchange-rate',
      HomeAction.manualInvoice => '/sale/manual',
      HomeAction.allInvoices => '/sales',
    }),
  ),
};
