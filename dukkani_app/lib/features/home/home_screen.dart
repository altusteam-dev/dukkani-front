import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_layout.dart';
import '../../core/widgets/app_bottom_nav.dart';
import 'models/home_data.dart';
import 'widgets/home_header.dart';
import 'widgets/latest_invoices.dart';
import 'widgets/quick_actions.dart';
import 'widgets/sales_card.dart';

/// Taps on the home screen that lead to other screens.
enum HomeAction {
  notifications,
  scanBarcode,
  exchangeRate,
  manualInvoice,
  allInvoices,
}

/// 01.01 | الرئيسية
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.data,
    this.onAction,
    this.onInvoiceTap,
    this.onTabSelected,
  });

  final HomeData data;
  final ValueChanged<HomeAction>? onAction;
  final ValueChanged<InvoiceSummary>? onInvoiceTap;
  final ValueChanged<AppTab>? onTabSelected;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  /// The latest ones, or the first ones that match the search.
  List<InvoiceSummary> get _invoices => widget.data.latestInvoices
      .where((invoice) => invoice.matches(_query))
      .take(_query.trim().isEmpty ? 5 : 20)
      .toList();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconBrightness = isDark ? Brightness.light : Brightness.dark;
    final data = widget.data;
    final invoices = _invoices;
    void act(HomeAction action) => widget.onAction?.call(action);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: iconBrightness,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: iconBrightness,
      ),
      child: Scaffold(
        extendBody: true,
        bottomNavigationBar: AppBottomNav(
          current: AppTab.home,
          onSelected: widget.onTabSelected,
        ),
        body: SafeArea(
          bottom: false,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppLayout.maxContentWidth,
              ),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  AppLayout.pageMargin,
                  8,
                  AppLayout.pageMargin,
                  AppBottomNav.height + AppBottomNav.bottomGap(context) + 16,
                ),
                children: [
                  HomeHeader(
                    dateLabel: data.dateLabel,
                    hasUnread: data.hasUnreadNotifications,
                    onNotifications: () => act(HomeAction.notifications),
                  ),
                  const SizedBox(height: 10),
                  SalesCard(
                    greeting: data.greeting,
                    shopName: data.shopName,
                    onScan: () => act(HomeAction.scanBarcode),
                  ),
                  const SizedBox(height: 16),
                  QuickActions(
                    usdRate: data.usdRate,
                    usdRateUpdatedAt: data.usdRateUpdatedAt,
                    onManualInvoice: () => act(HomeAction.manualInvoice),
                    onExchangeRate: () => act(HomeAction.exchangeRate),
                  ),
                  const SizedBox(height: 20),
                  LatestInvoicesHeader(
                    onViewAll: () => act(HomeAction.allInvoices),
                  ),
                  const SizedBox(height: 8),
                  InvoiceSearchField(
                    onChanged: (text) => setState(() => _query = text),
                  ),
                  const SizedBox(height: 12),
                  if (invoices.isEmpty) const NoInvoicesFound(),
                  for (final invoice in invoices)
                    InvoiceRow(
                      invoice: invoice,
                      onTap: () => widget.onInvoiceTap?.call(invoice),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
