import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../models/chord_model.dart';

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

        final center = Offset(
          size / 2,
          size / 2,
        );

        final radius =
            size * AppConstants.wheelRadiusFactor;

        const bubbleHalf =
            AppConstants.chordBubbleSize / 2;

        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _WheelGuidePainter(
                    radius: radius,
                  ),
                ),
              ),

              Positioned.fill(
                child: Center(
                  child: _ExternalToggleButton(
                    isActive:
                        showExternalChords,
                    onTap:
                        onToggleExternal,
                  ),
                ),
              ),

              ...List.generate(
                chords.length,
                (index) {
                  final angle =
                      (2 * pi * index /
                              chords.length) -
                          pi / 2;

                  final dx =
                      center.dx +
                      radius * cos(angle) -
                      bubbleHalf;

                  final dy =
                      center.dy +
                      radius * sin(angle) -
                      bubbleHalf;

                  final chord = chords[index];

                  return Positioned(
                    left: dx,
                    top: dy,
                    child: _ChordBubble(
                      chord: chord,
                      isActive:
                          chord == activeChord,
                      onTap: () {
                        onChordTap(chord);
                      },
                    ),
                  );
                },
              ),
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

  static const Color _purple =
      Color(0xFF2D93A5);

  static const Color _lightPurple =
      Color(0xFFEADCF6);

  @override
  Widget build(BuildContext context) {
    final isExternal = chord.isExternal;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration:
            const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        width: AppConstants.chordBubbleSize,
        height: AppConstants.chordBubbleSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive
              ? _purple
              : _lightPurple,
          border: isExternal
              ? Border.all(
                  color: _purple,
                  width: 1.5,
                )
              : null,
        ),
        child: Text(
          chord.fullName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize:
                chord.fullName.length > 4
                    ? 10
                    : chord.fullName.length > 2
                        ? 12
                        : 14,
            fontWeight: isActive
                ? FontWeight.w600
                : FontWeight.w500,
            color: isActive
                ? Colors.white
                : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _ExternalToggleButton
    extends StatelessWidget {
  final bool isActive;
  final VoidCallback onTap;

  const _ExternalToggleButton({
    required this.isActive,
    required this.onTap,
  });

  static const Color _purple =
      Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration:
            const Duration(milliseconds: 180),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: _purple,
            width: 1,
          ),
          color:
              isActive ? _purple : Colors.white,
        ),
        alignment: Alignment.center,
        child: Icon(
          isActive
              ? Icons.remove
              : Icons.add,
          size: 18,
          color: isActive
              ? Colors.white
              : _purple,
        ),
      ),
    );
  }
}

class _WheelGuidePainter
    extends CustomPainter {
  final double radius;

  const _WheelGuidePainter({
    required this.radius,
  });

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = Colors.black.withValues(
        alpha: 0.06,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(
      Offset(
        size.width / 2,
        size.height / 2,
      ),
      radius +
          AppConstants.chordBubbleSize / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _WheelGuidePainter old,
  ) {
    return old.radius != radius;
  }
}