import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../models/guitar_shape.dart';
import '../widgets/guitar_shape_diagram.dart';

class ChordShapesScreen extends StatefulWidget {
  final String chordName;

  const ChordShapesScreen({
    super.key,
    required this.chordName,
  });

  @override
  State<ChordShapesScreen> createState() => _ChordShapesScreenState();
}

class _ChordShapesScreenState extends State<ChordShapesScreen> {
  static const Color _primaryPurple = Color(0xFF2D93A5);

  static const Color _background = Color(0xFFFAF8FC);

  @override
  void initState() {
    super.initState();

    _loadShapes();
  }

  void _loadShapes() {
    context.read<ShapesBloc>().add(
          LoadShapesForChord(widget.chordName),
        );
  }

  Widget _buildBody(
    BuildContext context,
    ShapesState state,
  ) {
    // Carregamento dos dados.
    if (state.chordName != widget.chordName ||
        state.listStatus == ShapeLoadStatus.initial ||
        state.listStatus == ShapeLoadStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Erro durante a consulta.
    if (state.listStatus == ShapeLoadStatus.failure) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(
                state.errorMessage ?? 'Não foi possível carregar as Shapes.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _loadShapes,
                child: const Text(
                  'Tentar novamente',
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Consulta concluída, mas sem registros.
    if (state.shapes.isEmpty) {
      return _EmptyShapes(
        chordName: widget.chordName,
      );
    }

    // Listagem das Shapes recuperadas do Firestore.
    return ListView.separated(
      padding: const EdgeInsets.only(
        bottom: 90,
      ),
      itemCount: state.shapes.length,
      separatorBuilder: (_, __) => const Divider(
        height: 1,
        thickness: 0.5,
      ),
      itemBuilder: (context, index) {
        final shape = state.shapes[index];

        return _ShapeListTile(
          key: ValueKey(shape.id),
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
          body: _buildBody(context, state),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              context.pushNamed(
                'createShape',
                pathParameters: {
                  'chord': widget.chordName,
                },
              );
            },
            backgroundColor: _primaryPurple,
            foregroundColor: Colors.white,
            elevation: 1,
            shape: const StadiumBorder(),
            label: const Icon(
              Icons.add,
              size: 20,
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }
}

// Item individual da listagem de Shapes.
class _ShapeListTile extends StatelessWidget {
  final GuitarShape shape;
  final VoidCallback onTap;

  const _ShapeListTile({
    super.key,
    required this.shape,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFDF8FF),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Miniatura do diagrama da Shape.
              SizedBox(
                width: 100,
                height: 100,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: GuitarShapeDiagram(
                    shape: shape,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Informações da Shape.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      shape.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      shape.positionLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.chevron_right,
                size: 18,
                color: Colors.black54,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Estado apresentado quando não existem Shapes.
class _EmptyShapes extends StatelessWidget {
  final String chordName;

  const _EmptyShapes({
    required this.chordName,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
