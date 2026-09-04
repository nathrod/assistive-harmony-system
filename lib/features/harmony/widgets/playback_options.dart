import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/harmony_controller.dart';
import '../models/chord_model.dart';

class PlaybackOptions extends StatelessWidget {
  final ChordModel chord;

  const PlaybackOptions({super.key, required this.chord});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HarmonyController>();
    final isPlaying = controller.isPlaying;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            chord.fullName,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
          ),

          const SizedBox(height: 6),

          Text(
            chord.notesLabel,
            style: const TextStyle(fontSize: 13, color: Colors.black45, letterSpacing: 2),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Strumming
              SizedBox(
                width: 148,
                child: FilledButton(
                  onPressed: isPlaying ? null : () => controller.playStrumming(chord),
                  child: isPlaying
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Strumming'),
                ),
              ),

              const SizedBox(width: 12),

              // Arpejo
              SizedBox(
                width: 148,
                child: OutlinedButton(
                  onPressed: isPlaying ? null : () => controller.playArpeggio(chord),
                  child: const Text('Arpejo'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          if (chord.isExternal)
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text(
                'Acorde externo ao campo',
                style: TextStyle(fontSize: 11, color: Colors.black38),
              ),
            ),
        ],
      ),
    );
  }
}
