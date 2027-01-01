import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Stand-in for the live camera preview, drawn from the design. Replace with
/// the real preview when scanning is built.
class CameraBackdrop extends StatelessWidget {
  const CameraBackdrop({super.key});

  @override
  Widget build(BuildContext context) => const RepaintBoundary(
    child: CustomPaint(painter: _ShelvesPainter(), size: Size.infinite),
  );
}

class _ShelvesPainter extends CustomPainter {
  const _ShelvesPainter();

  static const _products = [
    Color(0x47777569),
    Color(0x47676D62),
    Color(0x4781765B),
    Color(0x475F676A),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    void fill(Color color) =>
        canvas.drawRect(Offset.zero & size, paint..color = color);

    fill(const Color(0xFF343736));
    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    final scale = math.max(size.width / 390, size.height / 891);
    canvas
      ..translate((size.width - 390 * scale) / 2, 0)
      ..scale(scale);
    for (var shelf = 0; shelf < 3; shelf++) {
      final top = 130.0 + shelf * 180;
      canvas.drawRect(
        Rect.fromLTWH(0, top + 145, 390, 8),
        paint..color = const Color(0xFF171918),
      );
      for (var i = 0; i < 4; i++) {
        final left = 12.0 + i * 94;
        canvas
          ..drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(left, top, 78, 145),
              const Radius.circular(8),
            ),
            paint..color = _products[(i + shelf) % 4],
          )
          ..drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(left + 10, top + 38, 58, 65),
              const Radius.circular(4),
            ),
            paint..color = const Color(0x21D5D0BF),
          );
      }
    }
    canvas.restore();
    fill(const Color(0x33000000));
  }

  @override
  bool shouldRepaint(_ShelvesPainter oldDelegate) => false;
}
