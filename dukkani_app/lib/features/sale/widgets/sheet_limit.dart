import 'package:flutter/widgets.dart';

/// Keeps a sheet at the height it has in the design; longer content scrolls.
class SheetLimit extends StatelessWidget {
  const SheetLimit({super.key, required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxHeight: height),
    child: child,
  );
}
