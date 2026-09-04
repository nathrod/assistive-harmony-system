import 'dart:math';
import 'package:flutter/material.dart';
import '../models/chord_model.dart';
import '../../../core/constants/app_constants.dart';

class CircularChordWheel extends StatelessWidget {
  final List<ChordModel> chords;
  final ChordModel? activeChord;
  final bool showExternalChords;
  final void Function(ChordModel) onChordTap;
  final VoidCallback onToggleExternal;

  const CircularChordWheel({
    super.key,
    required this.chords,
    required this.activeChord,
    required this.showExternalChords,
    required this.onChordTap,
    required this.onToggleExternal,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth.clamp(0.0, 340.0);
        final center = Offset(size / 2, size / 2);
        final radius = size * AppConstants.wheelRadiusFactor;
        const bubbleHalf = AppConstants.chordBubbleSize / 2;

        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _WheelGuidePainter(radius: radius)),
              ),

              Positioned.fill(
                child: Center(
                  child: _ExternalToggleButton(
                    isActive: showExternalChords,
                    onTap: onToggleExternal,
                  ),
                ),
              ),

              ...List.generate(chords.length, (i) {
                final angle = (2 * pi * i / chords.length) - pi / 2;
                final dx = center.dx + radius * cos(angle) - bubbleHalf;
                final dy = center.dy + radius * sin(angle) - bubbleHalf;

                return Positioned(
                  left: dx,
                  top: dy,
                  child: _ChordBubble(
                    chord: chords[i],
                    isActive: chords[i] == activeChord,
                    onTap: () => onChordTap(chords[i]),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
class _ChordBubble extends StatelessWidget {
  final ChordModel chord;
  final bool isActive;
  final VoidCallback onTap;

  const _ChordBubble({
    required this.chord,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isExternal = chord.isExternal;

    Color borderColor;
    Color bgColor;
    Color textColor;

    if (isActive) {
      borderColor = Colors.black;
      bgColor = Colors.black;
      textColor = Colors.white;
    } else if (isExternal) {
      borderColor = Colors.black38;
      bgColor = Colors.white;
      textColor = Colors.black54;
    } else {
      borderColor = Colors.black87;
      bgColor = Colors.white;
      textColor = Colors.black87;
    }

    final fontSize = chord.fullName.length > 4 ? 10.0 : chord.fullName.length > 2 ? 12.0 : 14.0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: AppConstants.chordBubbleSize,
        height: AppConstants.chordBubbleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: isActive ? 1.5 : 1.0),
          color: bgColor,
        ),
        alignment: Alignment.center,
        child: Text(
          chord.fullName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
class _ExternalToggleButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;

  const _ExternalToggleButton({required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black54, width: 1),
          color: isActive ? Colors.black : Colors.white,
        ),
        alignment: Alignment.center,
        child: Icon(
          isActive ? Icons.remove : Icons.add,
          size: 18,
          color: isActive ? Colors.white : Colors.black54,
        ),
      ),
    );
  }
}

class _WheelGuidePainter extends CustomPainter {
  final double radius;

  const _WheelGuidePainter({required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      radius + AppConstants.chordBubbleSize / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _WheelGuidePainter old) => old.radius != radius;
}
