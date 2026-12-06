import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_bottom_navigation_bar.dart';
import '../bloc/harmony_bloc.dart';
import '../bloc/harmony_event.dart';
import '../bloc/harmony_state.dart';
import '../widgets/circular_chord_wheel.dart';
import '../widgets/playback_options.dart';

class HarmonyScreen extends StatelessWidget {
  const HarmonyScreen({super.key});

  static const Color _primaryPurple = Color(0xFF2D93A5);
  static const Color _background = Color(0xFFFAF8FC);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HarmonyBloc, HarmonyState>(
      // Monitora alterações nas mensagens de erro de áudio.
      listenWhen: (previous, current) {
        return previous.playbackErrorMessage != current.playbackErrorMessage &&
            current.playbackErrorMessage != null;
      },

      // Apresenta uma mensagem caso a reprodução falhe.
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              state.playbackErrorMessage!,
            ),
          ),
        );
      },

      builder: (context, state) {
        final field = state.selectedField;

        if (field == null) {
          return const Scaffold(
            body: Center(
              child: Text(
                'Nenhum campo harmônico selecionado.',
              ),
            ),
            bottomNavigationBar: AppBottomNavigationBar(
              currentItem: AppNavigationItem.campos,
            ),
          );
        }

        return Scaffold(
          backgroundColor: _background,
          appBar: AppBar(
            backgroundColor: _primaryPurple,
            foregroundColor: Colors.black87,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                context.go(AppConstants.routeHome);
              },
            ),
            title: Text(
              field.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.gesture),
                onPressed: () {
                  final chord = state.activeChord ?? field.chords.first;

                  context.pushNamed(
                    'chordShapes',
                    pathParameters: {
                      'chord': chord.fullName,
                    },
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.speed),
                onPressed: () {
                  context.push(
                    AppConstants.routeTimer,
                  );
                },
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  Expanded(
                    child: Center(
                      child: CircularChordWheel(
                        chords: state.visibleChords,
                        activeChord: state.activeChord,
                        showExternalChords: state.showExternalChords,
                        onChordTap: (chord) {
                          context.read<HarmonyBloc>().add(
                                SelectChord(chord),
                              );
                        },
                        onToggleExternal: () {
                          context.read<HarmonyBloc>().add(
                                const ToggleExternalChords(),
                              );
                        },
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(
                      milliseconds: 200,
                    ),
                    child: state.activeChord == null
                        ? const SizedBox(
                            height: 100,
                          )
                        : PlaybackOptions(
                            key: ValueKey(
                              state.activeChord!.fullName,
                            ),
                            chord: state.activeChord!,
                            isPlaying: state.isPlaying,
                            onArpeggio: () {
                              context.read<HarmonyBloc>().add(
                                    PlayArpeggio(
                                      state.activeChord!,
                                    ),
                                  );
                            },
                            onStrumming: () {
                              context.read<HarmonyBloc>().add(
                                    PlayStrumming(
                                      state.activeChord!,
                                    ),
                                  );
                            },
                          ),
                  ),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
          bottomNavigationBar: const AppBottomNavigationBar(
            currentItem: AppNavigationItem.campos,
          ),
        );
      },
    );
  }
}
