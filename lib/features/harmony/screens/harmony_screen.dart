import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/harmony_controller.dart';
import '../widgets/circular_chord_wheel.dart';
import '../widgets/playback_options.dart';

class HarmonyScreen extends StatelessWidget {
  const HarmonyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, size: 22),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<HarmonyController>(
        builder: (context, controller, _) {
          final field = controller.selectedField;

          if (field == null) {
            return const Center(child: Text('Nenhum campo selecionado.'));
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4),
                child: Text(
                  field.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),

              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: CircularChordWheel(
                      chords: controller.visibleChords,
                      activeChord: controller.activeChord,
                      showExternalChords: controller.showExternalChords,
                      onChordTap: controller.selectChord,
                      onToggleExternal: controller.toggleExternalChords,
                    ),
                  ),
                ),
              ),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 1),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
                  child: child,
                ),
                child: controller.activeChord != null
                    ? PlaybackOptions(
                        key: ValueKey(controller.activeChord!.fullName),
                        chord: controller.activeChord!,
                      )
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }
}
