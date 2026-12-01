import 'package:flutter/material.dart';

import '../models/guitar_shape.dart';

class GuitarShapeDiagram
    extends StatelessWidget {
  final GuitarShape shape;

  const GuitarShapeDiagram({
    super.key,
    required this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 280,
      child: CustomPaint(
        painter:
            _GuitarShapePainter(shape),
      ),
    );
  }
}

class _GuitarShapePainter
    extends CustomPainter {
  final GuitarShape shape;

  _GuitarShapePainter(this.shape);

  static const Color _purple =
      Color(0xFF2D93A5);

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    const stringCount = 6;
    const fretCount = 5;

    final left = size.width * 0.13;
    final right = size.width * 0.87;

    final top = size.height * 0.20;
    final bottom = size.height * 0.88;

    final fretboardWidth =
        right - left;

    final fretboardHeight =
        bottom - top;

    final stringSpacing =
        fretboardWidth /
        (stringCount - 1);

    final fretSpacing =
        fretboardHeight /
        fretCount;

    final boardPaint = Paint()
      ..color =
          const Color(0xFF6A4935);

    canvas.drawRect(
      Rect.fromLTRB(
        left,
        top,
        right,
        bottom,
      ),
      boardPaint,
    );

    final stringPaint = Paint()
      ..color =
          Colors.white70
      ..strokeWidth = 1.2;

    for (
      var stringIndex = 0;
      stringIndex < stringCount;
      stringIndex++
    ) {
      final x =
          left +
          stringIndex *
              stringSpacing;

      canvas.drawLine(
        Offset(x, top),
        Offset(x, bottom),
        stringPaint,
      );
    }

    final fretPaint = Paint()
      ..color =
          Colors.white70
      ..strokeWidth = 1.5;

    for (
      var fret = 0;
      fret <= fretCount;
      fret++
    ) {
      final y =
          top +
          fret *
              fretSpacing;

      canvas.drawLine(
        Offset(left, y),
        Offset(right, y),
        fretPaint,
      );
    }

    for (
      var stringIndex = 0;
      stringIndex <
          shape.frets.length;
      stringIndex++
    ) {
      final fret =
          shape.frets[stringIndex];

      final x =
          left +
          stringIndex *
              stringSpacing;

      if (fret == null) {
        _drawText(
          canvas,
          'X',
          Offset(
            x,
            top - 24,
          ),
        );

        continue;
      }

      if (fret == 0) {
        _drawText(
          canvas,
          'O',
          Offset(
            x,
            top - 24,
          ),
        );

        continue;
      }

      final relativeFret =
          fret -
          shape.baseFret +
          1;

      if (relativeFret < 1 ||
          relativeFret >
              fretCount) {
        continue;
      }

      final y =
          top +
          (relativeFret - 0.5) *
              fretSpacing;

      canvas.drawCircle(
        Offset(x, y),
        10,
        Paint()
          ..color = _purple,
      );
    }

    if (shape.baseFret > 1) {
      _drawText(
        canvas,
        '${shape.baseFret}ª',
        Offset(
          left - 25,
          top +
              fretSpacing / 2,
        ),
        fontSize: 12,
      );
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset position, {
    double fontSize = 14,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.black87,
          fontSize: fontSize,
          fontWeight:
              FontWeight.w500,
        ),
      ),
      textDirection:
          TextDirection.ltr,
    );

    painter.layout();

    painter.paint(
      canvas,
      Offset(
        position.dx -
            painter.width / 2,
        position.dy -
            painter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(
    covariant _GuitarShapePainter old,
  ) {
    return old.shape != shape;
  }
}