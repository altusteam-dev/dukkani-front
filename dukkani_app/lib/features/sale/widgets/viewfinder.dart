import 'package:flutter/widgets.dart';

import '../../../core/motion.dart';

/// Barcode frame with yellow corners and the scan line, which moves up and
/// down while the camera looks.
class Viewfinder extends StatefulWidget {
  const Viewfinder({super.key});

  static const size = Size(294, 167);

  @override
  State<Viewfinder> createState() => _ViewfinderState();
}

class _ViewfinderState extends State<Viewfinder>
    with SingleTickerProviderStateMixin {
  late final _line = AnimationController(
    vsync: this,
    value: .5,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void initState() {
    super.initState();
    if (endlessMotion) _line.repeat(reverse: true);
  }

  @override
  void dispose() {
    _line.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: Viewfinder.size,
      painter: _ViewfinderPainter(_line),
    ),
  );
}

class _ViewfinderPainter extends CustomPainter {
  _ViewfinderPainter(this.line) : super(repaint: line);

  /// Place of the scan line, from 0 at the top to 1.
  final Animation<double> line;

  static const _yellow = Color(0xFFFCD24F);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = _yellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final corner = Path()
      ..moveTo(0, 35)
      ..lineTo(0, 12)
      ..cubicTo(0, 4, 4, 0, 12, 0)
      ..lineTo(35, 0);
    for (final (x, y) in [(1.0, 1.0), (-1.0, 1.0), (1.0, -1.0), (-1.0, -1.0)]) {
      canvas
        ..save()
        ..translate(x > 0 ? 2 : size.width - 2, y > 0 ? 2 : size.height - 2)
        ..scale(x, y)
        ..drawPath(corner, stroke)
        ..restore();
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          12,
          24 + (size.height - 50) * Curves.easeInOut.transform(line.value),
          size.width - 24,
          2,
        ),
        const Radius.circular(1),
      ),
      Paint()..color = _yellow,
    );
  }

  @override
  bool shouldRepaint(_ViewfinderPainter oldDelegate) => false;
}
