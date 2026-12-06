import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_bottom_navigation_bar.dart';
import '../bloc/harmony_bloc.dart';
import '../bloc/harmony_event.dart';
import '../bloc/harmony_state.dart';

class TempoScreen extends StatelessWidget {
  const TempoScreen({super.key});

  static const Color _primaryPurple = Color.fromARGB(255, 111, 214, 232);
  // static const Color _darkPurple = Color.fromARGB(255, 15, 95, 109);
  static const Color _background = Color(0xFFFAF8FC);

  static const List<int> _presets = [
    60,
    80,
    100,
    120,
    140,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HarmonyBloc, HarmonyState>(
      builder: (context, state) {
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
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppConstants.routeHome);
                }
              },
            ),
            title: const Text(
              'Controle de Tempo',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              32,
              16,
              24,
            ),
            child: Column(
              children: [
                const Text(
                  'Ajuste a velocidade com que as notas '
                  'são tocadas no arpejo.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _TempoControlCard(
                  bpm: state.bpm,
                  onChanged: (bpm) {
                    context.read<HarmonyBloc>().add(
                          ChangeBpm(bpm),
                        );
                  },
                ),
                const SizedBox(height: 52),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _presets.map((bpm) {
                    return _TempoPreset(
                      bpm: bpm,
                      label: _tempoLabel(bpm),
                      selected: state.bpm == bpm,
                      onTap: () {
                        context.read<HarmonyBloc>().add(
                              ChangeBpm(bpm),
                            );
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          bottomNavigationBar: const AppBottomNavigationBar(
            currentItem: AppNavigationItem.campos,
          ),
        );
      },
    );
  }

  static String _tempoLabel(int bpm) {
    if (bpm <= 60) {
      return 'Lento';
    }

    if (bpm <= 80) {
      return 'Andante';
    }

    if (bpm <= 100) {
      return 'Moderato';
    }

    if (bpm <= 120) {
      return 'Allegro';
    }

    return 'Presto';
  }
}

class _TempoControlCard extends StatelessWidget {
  final int bpm;
  final ValueChanged<int> onChanged;

  const _TempoControlCard({
    required this.bpm,
    required this.onChanged,
  });

  static const Color _darkPurple = Color.fromARGB(255, 15, 95, 109);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        16,
        14,
        16,
        14,
      ),
      color: Colors.white,
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.timer_outlined,
                size: 24,
                color: _darkPurple,
              ),
              SizedBox(width: 6),
              Text(
                'Velocidade (BPM)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$bpm',
            style: const TextStyle(
              fontSize: 38,
              height: 1,
              fontWeight: FontWeight.w600,
              color: _darkPurple,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            TempoScreen._tempoLabel(bpm),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: _darkPurple,
              inactiveTrackColor: const Color(0xFFDCC8ED),
              thumbColor: _darkPurple,
              overlayColor: _darkPurple.withValues(alpha: 0.12),
              trackHeight: 4,
            ),
            child: Slider(
              min: 60,
              max: 140,
              divisions: 80,
              value: bpm.toDouble(),
              onChanged: (value) {
                onChanged(value.round());
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.music_note,
                      size: 18,
                      color: _darkPurple,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Lento',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Rápido',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.music_note,
                      size: 18,
                      color: _darkPurple,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TempoPreset extends StatelessWidget {
  final int bpm;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TempoPreset({
    required this.bpm,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  static const Color _darkPurple = Color.fromARGB(255, 15, 95, 109);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 150,
        ),
        width: 54,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? _darkPurple : Colors.white,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          children: [
            Text(
              '$bpm',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : _darkPurple,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                color: selected ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
