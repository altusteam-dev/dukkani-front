import 'package:material_ui/material_ui.dart';

import '../navigation/page_motion.dart';
import 'app_colors.dart';
import 'app_text.dart';

abstract final class AppTheme {
  static final light = _build(Brightness.light, AppColors.light);
  static final dark = _build(Brightness.dark, AppColors.dark);

  static ThemeData _build(Brightness brightness, AppColors colors) => ThemeData(
    brightness: brightness,
    fontFamily: AppText.family,
    scaffoldBackgroundColor: colors.page,
    colorScheme: ColorScheme.fromSeed(
      seedColor: colors.brand,
      brightness: brightness,
      primary: colors.brand,
      onPrimary: colors.onBrand,
      surface: colors.page,
      onSurface: colors.textPrimary,
    ),
    extensions: [colors],
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final platform in TargetPlatform.values)
          platform: const SlidePageTransitions(),
      },
    ),
  );
}
