import 'package:flutter/material.dart';

class GuitarShapeEditor extends StatelessWidget {
  final List<int?> frets;
  final ValueChanged<List<int?>> onChanged;

  const GuitarShapeEditor({
    super.key,
    required this.frets,
    required this.onChanged,
  });

  static const Color _purple = Color(0xFF2D93A5);

  static const List<String> _strings = [
    'E',
    'A',
    'D',
    'G',
    'B',
    'e',
  ];

  void _changeString(
    int stringIndex,
    int? value,
  ) {
    final updated = List<int?>.from(frets);

    updated[stringIndex] = value;

    onChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Toque nas casas para montar a shape',
          style: TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),

        const SizedBox(height: 16),

        // Estado das cordas: X, O ou nota pressionada.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            6,
            (index) {
              final value = frets[index];

              return SizedBox(
                width: 42,
                child: Column(
                  children: [
                    Text(
                      _strings[index],
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 6),

                    GestureDetector(
                      onTap: () {
                        _changeString(
                          index,
                          value == null ? 0 : null,
                        );
                      },
                      child: Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _purple,
                          ),
                          color: value == null || value == 0
                              ? const Color(0xFFF1E5FA)
                              : Colors.white,
                        ),
                        child: Text(
                          value == null
                              ? 'X'
                              : value == 0
                                  ? 'O'
                                  : '•',
                          style: const TextStyle(
                            color: _purple,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        // Braço do violão.
        Container(
          padding: const EdgeInsets.symmetric(
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF6A4935),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            children: List.generate(
              5,
              (fretIndex) {
                final fret = fretIndex + 1;

                return Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 24,
                      child: Text(
                        '$fret',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ),

                    ...List.generate(
                      6,
                      (stringIndex) {
                        final selected =
                            frets[stringIndex] == fret;

                        return GestureDetector(
                          onTap: () {
                            _changeString(
                              stringIndex,
                              selected ? 0 : fret,
                            );
                          },
                          child: Container(
                            width: 42,
                            height: 52,
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: Colors.white.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                                bottom: BorderSide(
                                  color: Colors.white.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 120,
                              ),
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selected
                                    ? _purple
                                    : Colors.transparent,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          'X = corda abafada   O = corda solta',
          style: TextStyle(
            fontSize: 10,
            color: Colors.black45,
          ),
        ),
      ],
    );
  }
}