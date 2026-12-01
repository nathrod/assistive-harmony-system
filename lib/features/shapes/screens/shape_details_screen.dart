import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../models/guitar_shape.dart';
import '../widgets/guitar_shape_diagram.dart';

class ShapeDetailsScreen
    extends StatefulWidget {
  final String shapeId;

  const ShapeDetailsScreen({
    super.key,
    required this.shapeId,
  });

  @override
  State<ShapeDetailsScreen>
      createState() =>
          _ShapeDetailsScreenState();
}

class _ShapeDetailsScreenState
    extends State<ShapeDetailsScreen> {
  static const Color _primaryPurple =
      Color.fromARGB(255, 155, 211, 221);

  static const Color _darkPurple =
      Color(0xFF2D93A5);

  static const Color _background =
      Color(0xFFFAF8FC);

  @override
  void initState() {
    super.initState();

    context.read<ShapesBloc>().add(
          LoadShapeDetails(
            widget.shapeId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
        ShapesBloc,
        ShapesState>(
      builder: (context, state) {
        final shape =
            state.selectedShape;

        if (shape == null ||
            shape.id !=
                widget.shapeId) {
          return Scaffold(
            backgroundColor:
                _background,
            appBar: _buildAppBar(
              context,
            ),
            body: const Center(
              child:
                  CircularProgressIndicator(),
            ),
            // bottomNavigationBar:
            //     const AppBottomNavigationBar(
            //   currentItem:
            //       AppNavigationItem.shapes,
            // ),
          );
        }

        return Scaffold(
          backgroundColor:
              _background,

          appBar:
              _buildAppBar(context),

          body: SingleChildScrollView(
            padding:
                const EdgeInsets.fromLTRB(
              24,
              46,
              24,
              32,
            ),
            child: Column(
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: 'Acorde: ',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.w600,
                          color:
                              Colors.black87,
                        ),
                      ),
                      TextSpan(
                        text:
                            shape.chordName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.w700,
                          color:
                              _darkPurple,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  _chordDescription(
                    shape,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 28),

                GuitarShapeDiagram(
                  shape: shape,
                ),

                const SizedBox(height: 12),

                _StringPositions(
                  shape: shape,
                ),

                const SizedBox(height: 24),

                FilledButton.icon(
                  style:
                      FilledButton.styleFrom(
                    backgroundColor:
                        _darkPurple,
                    foregroundColor:
                        Colors.white,
                    shape:
                        const CircleBorder(),
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Shape ${shape.name} selecionada.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.play_arrow,
                  ),
                  label:
                      const SizedBox.shrink(),
                ),

                const SizedBox(height: 4),

                const Text(
                  'Tocar',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // bottomNavigationBar:
          //     const AppBottomNavigationBar(
          //   currentItem:
          //       AppNavigationItem.shapes,
          // ),
        );
      },
    );
  }

  AppBar _buildAppBar(
    BuildContext context,
  ) {
    return AppBar(
      backgroundColor:
          _primaryPurple,
      foregroundColor:
          Colors.black87,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon:
            const Icon(Icons.arrow_back),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go(
              AppConstants.routeHome,
            );
          }
        },
      ),
      title: const Text(
        'Shapes',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _chordDescription(
    GuitarShape shape,
  ) {
    const noteNames = {
      'C': 'Dó',
      'D': 'Ré',
      'E': 'Mi',
      'F': 'Fá',
      'G': 'Sol',
      'A': 'Lá',
      'B': 'Si',
    };

    final chord =
        shape.chordName;

    if (chord.endsWith('m')) {
      final root = chord.substring(
        0,
        chord.length - 1,
      );

      return '${noteNames[root] ?? root} Menor';
    }

    return '${noteNames[chord] ?? chord} Maior';
  }
}

class _StringPositions
    extends StatelessWidget {
  final GuitarShape shape;

  const _StringPositions({
    required this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.center,
      children:
          shape.frets.map((fret) {
        return SizedBox(
          width: 38,
          child: Column(
            children: [
              Text(
                fret == null
                    ? 'X'
                    : '$fret',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}