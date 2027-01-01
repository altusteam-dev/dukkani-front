import 'package:flutter/widgets.dart';

import '../../data/shop.dart';
import 'report.dart';
import 'screens/export_report_screen.dart';
import 'screens/product_ranking_screen.dart';
import 'screens/report_period_screen.dart';
import 'screens/reports_screen.dart';
import 'widgets/report_page.dart';

/// The single reports are one layout, [ReportPage], with different numbers.
final Map<String, WidgetBuilder> reportsRoutes = {
  '/reports': (_) => const ReportsScreen(),
  // تقرير المبيعات (08.02)، ودون مبيعات (08.15).
  '/reports/sales': (_) => ReportPage((Shop shop) => shop.salesReport),
  '/reports/sales-empty': (_) =>
      ReportPage((shop) => shop.salesReport, empty: true),
  // الأرباح والخسائر (08.03).
  '/reports/profit': (_) => ReportPage((shop) => shop.profitReport),
  // تقرير المشتريات (08.04).
  '/reports/purchases': (_) => ReportPage((shop) => shop.purchasesReport),
  // تقرير المخزون (08.05).
  '/reports/stock': (_) => ReportPage((shop) => shop.stockReport),
  // تقرير الديون (08.06).
  '/reports/debts': (_) => ReportPage((shop) => shop.debtsReport),
  // تقرير المصروفات (08.07).
  '/reports/expenses': (_) => ReportPage((shop) => shop.expensesReport),
  // تقرير المرتجعات (08.08).
  '/reports/returns': (_) => ReportPage((shop) => shop.returnsReport),
  // تقرير السيولة (08.09).
  '/reports/cash': (_) => ReportPage((shop) => shop.cashReport),
  // تقرير الجرد (08.10).
  '/reports/inventory': (_) => ReportPage((shop) => shop.inventoryReport),
  // إحصاءات التصنيفات (08.16).
  '/reports/categories': (_) => ReportPage((shop) => shop.categoriesReport),
  '/reports/best-products': (_) => const ProductRankingScreen(),
  '/reports/least-products': (_) => const ProductRankingScreen(least: true),
  '/reports/period': (_) => const ReportPeriodScreen(),
  '/reports/export': (_) => const ExportReportScreen(),
};
