import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// شاشة البداية (90.01). The name grows in, then the line under it. Moves on
/// after a moment, or on a tap.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..forward();

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  /// [child] fading and rising into place between [from] and [to] of the time.
  Widget _appear(double from, double to, Widget child, {double start = 1}) {
    final part = CurvedAnimation(
      parent: _intro,
      curve: Interval(from, to, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: part,
      child: start == 1
          ? SlideTransition(
              position: Tween(
                begin: const Offset(0, .5),
                end: Offset.zero,
              ).animate(part),
              child: child,
            )
          : ScaleTransition(
              scale: Tween(begin: start, end: 1.0).animate(part),
              child: child,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AutoNext(
      to: '/setup',
      child: AppScaffold(
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => context.go('/setup'),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                const Spacer(flex: 306),
                _appear(
                  0,
                  .55,
                  start: .86,
                  Text(
                    'دكّـانيـ',
                    style: AppText.bold(
                      76,
                      line: 99,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                _appear(
                  .35,
                  .75,
                  Text(
                    'DUKKANI',
                    style: AppText.bold(
                      16,
                      line: 34,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                const Spacer(flex: 299),
                _appear(
                  .55,
                  1,
                  Text(
                    'إدارة محلك بكل بساطة',
                    style: AppText.regular(
                      13,
                      line: 32,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: 41 + MediaQuery.viewPaddingOf(context).bottom),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
