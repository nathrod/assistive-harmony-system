import 'package:flutter/material.dart';

import '../models/chord_model.dart';

class PlaybackOptions extends StatelessWidget {
  final ChordModel chord;
  final bool isPlaying;
  final VoidCallback onArpeggio;
  final VoidCallback onStrumming;

  const PlaybackOptions({
    super.key,
    required this.chord,
    required this.isPlaying,
    required this.onArpeggio,
    required this.onStrumming,
  });

  static const Color _purple =
      Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          chord.fullName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          chord.notesLabel,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
            letterSpacing: 2,
          ),
        ),

        const SizedBox(height: 18),

        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 130,
              height: 42,
              child: FilledButton.icon(
                style:
                    FilledButton.styleFrom(
                  backgroundColor: _purple,
                  foregroundColor:
                      Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(5),
                  ),
                ),
                onPressed:
                    isPlaying
                        ? null
                        : onArpeggio,
                icon: const Icon(
                  Icons.play_arrow,
                  size: 17,
                ),
                label:
                    const Text('Arpejo'),
              ),
            ),

            const SizedBox(width: 34),

            SizedBox(
              width: 130,
              height: 42,
              child: FilledButton.icon(
                style:
                    FilledButton.styleFrom(
                  backgroundColor: _purple,
                  foregroundColor:
                      Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(5),
                  ),
                ),
                onPressed:
                    isPlaying
                        ? null
                        : onStrumming,
                icon: const Icon(
                  Icons.play_arrow,
                  size: 17,
                ),
                label:
                    const Text('Strum'),
              ),
            ),
          ],
        ),

        // if (chord.isExternal) ...[
        //   const SizedBox(height: 8),
        // ],
      ],
    );
  }
}