import 'package:material_ui/material_ui.dart';

/// Rounded, coloured surface with a ripple.
class TapSurface extends StatelessWidget {
  const TapSurface({
    super.key,
    required this.color,
    required this.radius,
    required this.child,
    this.onTap,
    this.borderColor,
  });

  final Color color;
  final double radius;
  final Widget child;
  final VoidCallback? onTap;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    button: true,
    child: Material(
      color: color,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: borderColor == null
            ? BorderSide.none
            : BorderSide(color: borderColor!),
      ),
      child: InkWell(onTap: onTap, child: child),
    ),
  );
}
