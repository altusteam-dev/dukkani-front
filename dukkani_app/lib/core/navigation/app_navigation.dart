import 'package:flutter/widgets.dart';

import '../widgets/app_bottom_nav.dart';

/// Keeps the names of the open routes, so [AppNavigation.go] can return to a
/// screen that is already open instead of stacking a second copy.
class AppRouteStack extends NavigatorObserver {
  AppRouteStack._();

  static final instance = AppRouteStack._();

  final List<Route<dynamic>> _routes = [];

  bool contains(String path) => _routes.any((r) => r.settings.name == path);

  Route<dynamic>? get top => _routes.lastOrNull;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute == null) _routes.clear();
    _routes.add(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _routes.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _routes.remove(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final index = oldRoute == null ? -1 : _routes.indexOf(oldRoute);
    if (index < 0 || newRoute == null) return;
    _routes[index] = newRoute;
  }
}

/// Paths of the five main tabs.
const tabPaths = {
  AppTab.home: '/',
  AppTab.products: '/products',
  AppTab.invoices: '/sales',
  AppTab.debts: '/debts',
  AppTab.more: '/more',
};

/// Sales, purchases and returns are three sections of one screen, which lives
/// at the first path.
const invoiceSections = ['/sales', '/purchases', '/returns'];

/// Index in [invoiceSections] of the section on show.
final invoiceSection = ValueNotifier(0);

/// Argument for a screen opened to pick a value, which it closes with.
const pickValue = 'pick';

/// Argument for the scanner when the barcode is for a new product.
const newBarcode = 'new-barcode';

extension AppNavigation on BuildContext {
  /// Opens [path]. Closes an open sheet first, then returns to the screen if it
  /// is already open, or pushes it. Main tabs always sit right above home.
  /// [arguments] reach a newly opened screen only.
  void go(String path, {Object? arguments}) {
    final section = invoiceSections.indexOf(path);
    if (section >= 0) {
      invoiceSection.value = section;
      path = invoiceSections.first;
    }
    final navigator = Navigator.of(this);
    final stack = AppRouteStack.instance;
    if (stack.top is PopupRoute) navigator.pop();
    if (stack.contains(path)) {
      navigator.popUntil((r) => r.settings.name == path);
    } else if (tabPaths.containsValue(path)) {
      navigator.pushNamedAndRemoveUntil(path, (r) => r.isFirst);
    } else {
      navigator.pushNamed(path, arguments: arguments);
    }
  }

  /// Opens [path] in place of every open screen whose path starts with
  /// [leaving], once an operation is done.
  void finish(String path, {required String leaving, Object? arguments}) =>
      Navigator.of(this).pushNamedAndRemoveUntil(
        path,
        (r) => r.isFirst || !(r.settings.name ?? '').startsWith(leaving),
        arguments: arguments,
      );

  /// Whether this screen was opened with [pickValue].
  bool get picksValue => ModalRoute.of(this)?.settings.arguments == pickValue;

  /// Starts the app's main screens, so going back does not return to the
  /// splash and setup screens.
  void goHome() =>
      Navigator.of(this).pushNamedAndRemoveUntil('/', (_) => false);

  void openTab(AppTab tab) => go(tabPaths[tab]!);

  void back() => Navigator.of(this).maybePop();
}
