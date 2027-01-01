import 'dart:async';

import 'package:flutter/widgets.dart';

import '../navigation/app_navigation.dart';

/// Opens [to] after a moment. Stands in for work that ends by itself, on the
/// splash and progress screens, until the business logic drives them.
class AutoNext extends StatefulWidget {
  const AutoNext({super.key, required this.to, required this.child});

  final String to;
  final Widget child;

  @override
  State<AutoNext> createState() => _AutoNextState();
}

class _AutoNextState extends State<AutoNext> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2500), _next);
  }

  void _next() {
    if (ModalRoute.of(context)?.isCurrent ?? false) context.go(widget.to);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
