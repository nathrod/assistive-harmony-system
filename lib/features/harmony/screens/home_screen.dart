import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:harmony/core/widgets/app_bottom_navigation_bar.dart';

import '../../../core/constants/app_constants.dart';
import '../bloc/harmony_bloc.dart';
import '../bloc/harmony_event.dart';
import '../bloc/harmony_state.dart';
import '../models/harmonic_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color _primaryPurple = Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primaryPurple,
        foregroundColor: Colors.black87,
        elevation: 0,
        // leading: IconButton(
        //   icon: const Icon(Icons.menu),
        //   onPressed: () {
        //     // fase 2
        //   },
        // ),
        title: const Text(
          'Campos Harmônicos',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.search),
        //     onPressed: () {
        //       // fase 2
        //     },
        //   ),
        // ],
      ),

      body: BlocBuilder<HarmonyBloc, HarmonyState>(
        builder: (context, state) {
          if (state.fields.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final fields = _sortFields(state.fields);

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Escolha um campo harmônico para\nexplorar acordes e sons.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: ListView.separated(
                    itemCount: fields.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final field = fields[index];

                      return _HarmonicFieldCard(
                        field: field,
                        onTap: () {
                          context.read<HarmonyBloc>().add(
                                SelectField(field),
                              );

                          context.go(
                            AppConstants.routeHarmony,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),

      bottomNavigationBar: const AppBottomNavigationBar(currentItem: AppNavigationItem.campos),
    );
  }

  List<HarmonicField> _sortFields(
    List<HarmonicField> fields,
  ) {
    const order = [
      'C',
      'D',
      'E',
      'F',
      'G',
      'A',
      'B',
    ]; //pegar de data

    final sortedFields = [...fields];

    sortedFields.sort(
      (a, b) {
        final aIndex = order.indexOf(a.rootNote);
        final bIndex = order.indexOf(b.rootNote);

        return aIndex.compareTo(bIndex);
      },
    );

    return sortedFields;
  }
}

class _HarmonicFieldCard extends StatelessWidget {
  final HarmonicField field;
  final VoidCallback onTap;

  const _HarmonicFieldCard({
    required this.field,
    required this.onTap,
  });

  static const Color _cardBackground = Color(0xFFF8F3FC);
  static const Color _circleBackground = Color(0xFFEAD7FA);
  static const Color _purple = Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _cardBackground,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.black26,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: _circleBackground,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  field.rootNote,
                  style: const TextStyle(
                    color: _purple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      field.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      '${_noteName(field.rootNote)} - Campo Harmônico Maior',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _noteName(String note) {
    const names = {
      'C': 'Dó',
      'D': 'Ré',
      'E': 'Mi',
      'F': 'Fá',
      'G': 'Sol',
      'A': 'Lá',
      'B': 'Si',
    };

    return names[note] ?? note;
  }
}