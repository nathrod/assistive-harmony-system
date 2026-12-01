import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../models/guitar_shape.dart';

class ChordShapesScreen extends StatefulWidget {
  final String chordName;

  const ChordShapesScreen({
    super.key,
    required this.chordName,
  });

  @override
  State<ChordShapesScreen> createState() =>
      _ChordShapesScreenState();
}

class _ChordShapesScreenState
    extends State<ChordShapesScreen> {
  static const Color _primaryPurple =
      Color(0xFF2D93A5);

  static const Color _background =
      Color(0xFFFAF8FC);

  @override
  void initState() {
    super.initState();

    context.read<ShapesBloc>().add(
          LoadShapesForChord(
            widget.chordName,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShapesBloc, ShapesState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: _background,

          appBar: AppBar(
            backgroundColor: _primaryPurple,
            foregroundColor: Colors.black87,
            elevation: 0,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back,
              ),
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
          ),

          body: state.shapes.isEmpty
              ? _EmptyShapes(
                  chordName: widget.chordName,
                )
              : ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: state.shapes.length,
                  separatorBuilder: (_, __) =>
                      const Divider(
                    height: 1,
                    thickness: 0.5,
                  ),
                  itemBuilder: (
                    context,
                    index,
                  ) {
                    final shape =
                        state.shapes[index];

                    return _ShapeListTile(
                      shape: shape,
                      onTap: () {
                        context.pushNamed(
                          'shapeDetails',
                          pathParameters: {
                            'id': shape.id,
                          },
                        );
                      },
                    );
                  },
                ),

          floatingActionButton:
              FloatingActionButton.extended(
            onPressed: () {
              context.pushNamed(
                'createShape',
                pathParameters: {
                  'chord': widget.chordName,
                },
              );
            },
            backgroundColor:
                const Color(0xFF2D93A5),
            foregroundColor: Colors.white,
            elevation: 1,
            shape: const StadiumBorder(),
            label: const Icon(
              Icons.add,
              size: 20,
            ),
          ),

          floatingActionButtonLocation:
              FloatingActionButtonLocation
                  .centerFloat,

          // bottomNavigationBar:
          //     const AppBottomNavigationBar(
          //   currentItem:
          //       AppNavigationItem.shapes,
          // ),
        );
      },
    );
  }
}

class _ShapeListTile
    extends StatelessWidget {
  final GuitarShape shape;
  final VoidCallback onTap;

  const _ShapeListTile({
    required this.shape,
    required this.onTap,
  });

  static const Color _purple =
      Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFDF8FF),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 2,
        ),
        leading: const Icon(
          Icons.stars_outlined,
          size: 18,
          color: _purple,
        ),
        title: Text(
          shape.name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              shape.positionLabel,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: Colors.black54,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class _EmptyShapes
    extends StatelessWidget {
  final String chordName;

  const _EmptyShapes({
    required this.chordName,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(32),
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            const Icon(
              Icons.gesture,
              size: 44,
              color: Colors.black38,
            ),

            const SizedBox(height: 12),

            Text(
              'Nenhuma shape disponível para $chordName.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}