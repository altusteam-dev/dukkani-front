import 'package:flutter/widgets.dart';

/// Thmanyah Sans styles. [line] is the line height in design pixels.
abstract final class AppText {
  static const family = 'ThmanyahSans';

  static TextStyle regular(double size, {required double line, Color? color}) =>
      _style(FontWeight.w400, size, line, color);

  static TextStyle medium(double size, {required double line, Color? color}) =>
      _style(FontWeight.w500, size, line, color);

  static TextStyle bold(double size, {required double line, Color? color}) =>
      _style(FontWeight.w700, size, line, color);

  static TextStyle black(double size, {required double line, Color? color}) =>
      _style(FontWeight.w900, size, line, color);

  /// Caret height for a font [size]. Without it the caret fills the whole line.
  static double cursor(double size) => size * 1.35;

  static TextStyle _style(
    FontWeight weight,
    double size,
    double line,
    Color? color,
  ) => TextStyle(
    fontFamily: family,
    fontWeight: weight,
    fontSize: size,
    height: line / size,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: 0,
    color: color,
  );
}
