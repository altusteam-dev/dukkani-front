import 'package:material_ui/material_ui.dart';

/// A page comes in from the side that reading goes to, left in Arabic, over
/// the last one, which moves a little the other way and darkens.
class SlidePageTransitions extends PageTransitionsBuilder {
  const SlidePageTransitions();

  static const _shade = Color(0x29000000);

  @override
  Duration get transitionDuration => const Duration(milliseconds: 320);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 260);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final side = Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;
    CurvedAnimation eased(Animation<double> parent) => CurvedAnimation(
      parent: parent,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final under = eased(secondaryAnimation);
    return SlideTransition(
      position: Tween(
        begin: Offset(side, 0),
        end: Offset.zero,
      ).animate(eased(animation)),
      child: SlideTransition(
        position: Tween(
          begin: Offset.zero,
          end: Offset(-side * .24, 0),
        ).animate(under),
        child: DecoratedBoxTransition(
          position: DecorationPosition.foreground,
          decoration: DecorationTween(
            begin: const BoxDecoration(color: Color(0x00000000)),
            end: const BoxDecoration(color: _shade),
          ).animate(under),
          child: child,
        ),
      ),
    );
  }
}

/// Fades a page in where it is, for the main tabs, the splash and the screens
/// that end a long job.
class FadePageRoute<T> extends PageRouteBuilder<T> {
  FadePageRoute({
    required super.settings,
    required WidgetBuilder builder,
    Duration duration = const Duration(milliseconds: 180),
  }) : super(
         transitionDuration: duration,
         reverseTransitionDuration: duration,
         pageBuilder: (context, _, _) => builder(context),
         transitionsBuilder: (context, animation, _, child) => FadeTransition(
           opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
           child: child,
         ),
       );
}
