import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'core/navigation/app_navigation.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_mode.dart';
import 'data/shop.dart';

class DukkaniApp extends StatelessWidget {
  const DukkaniApp({super.key, this.themeMode, this.initialRoute = '/'});

  /// Overrides the mode picked in the appearance screen.
  final ThemeMode? themeMode;
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return ShopScope(
      child: ValueListenableBuilder(
        valueListenable: appThemeMode,
        builder: (context, mode, _) => MaterialApp(
          title: 'دكاني',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode ?? mode,
          scrollBehavior: const _AppScrollBehavior(),
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          // Larger system fonts are respected up to the size the cards can hold.
          builder: (context, child) => MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: child!,
          ),
          navigatorObservers: [AppRouteStack.instance],
          onGenerateRoute: onGenerateAppRoute,
          initialRoute: initialRoute,
        ),
      ),
    );
  }
}

/// Lists can be dragged with a mouse too, for the preview in the browser.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => PointerDeviceKind.values.toSet();
}
