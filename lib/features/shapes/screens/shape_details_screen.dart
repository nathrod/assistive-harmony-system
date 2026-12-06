import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../login/bloc/auth_bloc.dart';
import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../models/guitar_shape.dart';
import '../widgets/guitar_shape_diagram.dart';

class ShapeDetailsScreen extends StatefulWidget {
  final String shapeId;

  const ShapeDetailsScreen({
    super.key,
    required this.shapeId,
  });

  @override
  State<ShapeDetailsScreen> createState() => _ShapeDetailsScreenState();
}

class _ShapeDetailsScreenState extends State<ShapeDetailsScreen> {
  static const Color _primaryPurple = Color.fromARGB(255, 155, 211, 221);

  static const Color _darkPurple = Color(0xFF2D93A5);

  static const Color _background = Color(0xFFFAF8FC);

  bool _deleteRequested = false;

  String? _deletedShapeChord;

  @override
  void initState() {
    super.initState();
    _loadShape();
  }

  // Carrega os detalhes da Shape.
  void _loadShape() {
    context.read<ShapesBloc>().add(
          LoadShapeDetails(widget.shapeId),
        );
  }

  // Verifica se o usuário é proprietário da Shape.
  bool _isOwner(GuitarShape shape) {
    final userId = context.read<AuthBloc>().state.user?.uid;

    return userId != null && shape.ownerId == userId;
  }

  // Abre a tela de edição.
  void _editShape(GuitarShape shape) {
    if (!_isOwner(shape)) return;

    context.pushNamed(
      'editShape',
      pathParameters: {
        'id': shape.id,
      },
      extra: shape,
    );
  }

  // Solicita a reprodução das notas da Shape.
  void _playShape(GuitarShape shape) {
    context.read<ShapesBloc>().add(
          PlayShape(shape: shape),
        );
  }

  // Solicita confirmação antes da exclusão.
  Future<void> _confirmDelete(
    GuitarShape shape,
  ) async {
    if (!_isOwner(shape)) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Excluir Shape',
          ),
          content: Text(
            'Deseja excluir a Shape "${shape.name}"?\n\n'
            'Essa ação não poderá ser desfeita.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) {
      return;
    }

    // Verifica novamente a propriedade após o Dialog.
    if (!_isOwner(shape)) return;

    final bloc = context.read<ShapesBloc>();
    final state = bloc.state;

    if (state.saveStatus == ShapeSaveStatus.saving ||
        state.updateStatus == ShapeMutationStatus.processing ||
        state.deleteStatus == ShapeMutationStatus.processing) {
      return;
    }

    _deleteRequested = true;
    _deletedShapeChord = shape.chordName;

    bloc.add(
      DeleteShape(shape: shape),
    );
  }

  // Retorna à biblioteca após excluir.
  void _returnToLibrary() {
    if (context.canPop()) {
      context.pop();
    } else if (_deletedShapeChord != null) {
      context.goNamed(
        'chordShapes',
        pathParameters: {
          'chord': _deletedShapeChord!,
        },
      );
    } else {
      context.goNamed('home');
    }
  }

  // Trata o resultado da exclusão.
  void _handleDeleteStatus(
    BuildContext context,
    ShapesState state,
  ) {
    if (!_deleteRequested) return;

    if (state.deleteStatus == ShapeMutationStatus.success) {
      _deleteRequested = false;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Shape excluída com sucesso.',
          ),
        ),
      );

      _returnToLibrary();
    } else if (state.deleteStatus == ShapeMutationStatus.failure) {
      _deleteRequested = false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            state.errorMessage ?? 'Não foi possível excluir a Shape.',
          ),
        ),
      );
    } else if (state.deleteStatus == ShapeMutationStatus.initial) {
      _deleteRequested = false;
    }
  }

  // Trata possíveis falhas na reprodução de áudio.
  void _handlePlaybackStatus(
    BuildContext context,
    ShapesState state,
  ) {
    if (state.playbackStatus == ShapePlaybackStatus.failure) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            state.playbackErrorMessage ??
                'Não foi possível reproduzir a Shape.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.watch<AuthBloc>().state.user?.uid;

    return MultiBlocListener(
      listeners: [
        // Monitora as operações de exclusão.
        BlocListener<ShapesBloc, ShapesState>(
          listenWhen: (previous, current) {
            return previous.deleteStatus != current.deleteStatus;
          },
          listener: _handleDeleteStatus,
        ),

        // Monitora as operações de reprodução de áudio.
        BlocListener<ShapesBloc, ShapesState>(
          listenWhen: (previous, current) {
            return previous.playbackStatus != current.playbackStatus;
          },
          listener: _handlePlaybackStatus,
        ),
      ],
      child: BlocBuilder<ShapesBloc, ShapesState>(
        builder: (context, state) {
          final isProcessing = state.saveStatus == ShapeSaveStatus.saving ||
              state.updateStatus == ShapeMutationStatus.processing ||
              state.deleteStatus == ShapeMutationStatus.processing;

          return Scaffold(
            backgroundColor: _background,
            appBar: _buildAppBar(isProcessing),
            body: _buildBody(
              context,
              state,
              userId,
              isProcessing,
            ),
          );
        },
      ),
    );
  }

  AppBar _buildAppBar(bool isProcessing) {
    return AppBar(
      backgroundColor: _primaryPurple,
      foregroundColor: Colors.black87,
      centerTitle: true,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: isProcessing
            ? null
            : () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.goNamed('home');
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

  Widget _buildBody(
    BuildContext context,
    ShapesState state,
    String? userId,
    bool isProcessing,
  ) {
    // Trata falhas na recuperação da Shape.
    if (state.detailStatus == ShapeLoadStatus.failure) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.black54,
              ),
              const SizedBox(height: 16),
              Text(
                state.errorMessage ?? 'Não foi possível carregar a Shape.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _loadShape,
                child: const Text(
                  'Tentar novamente',
                ),
              ),
            ],
          ),
        ),
      );
    }

    final shape = state.selectedShape;

    // Aguarda o carregamento dos dados.
    if (state.detailStatus == ShapeLoadStatus.initial ||
        state.detailStatus == ShapeLoadStatus.loading ||
        shape == null ||
        shape.id != widget.shapeId) {
      return const Center(
        child: CircularProgressIndicator(
          color: _darkPurple,
        ),
      );
    }

    // Impede a exibição de dados privados de outra sessão.
    if (shape.isCustom && shape.ownerId != userId) {
      return const Center(
        child: Text('Shape não disponível.'),
      );
    }

    final isOwner = userId != null && shape.ownerId == userId;

    // Verifica se existe uma reprodução em andamento.
    final isPlaying = state.playbackStatus == ShapePlaybackStatus.playing;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        24,
        46,
        24,
        32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(
                  text: 'Acorde: ',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: shape.chordName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            style: const TextStyle(
              fontSize: 22,
              color: _darkPurple,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            _chordDescription(shape),
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 28),

          // Diagrama da Shape.
          GuitarShapeDiagram(
            shape: shape,
          ),

          const SizedBox(height: 12),

          // Posições das seis cordas.
          _StringPositions(
            shape: shape,
          ),

          const SizedBox(height: 24),

          // Botão Tocar.
          // FilledButton.icon(
          //   style: FilledButton.styleFrom(
          //     backgroundColor: _darkPurple,
          //     foregroundColor: Colors.white,
          //     shape: const CircleBorder(),
          //     padding: const EdgeInsets.all(16),
          //   ),
          //   onPressed:
          //       isProcessing || isPlaying ? null : () => _playShape(shape),
          //   icon: isPlaying
          //       ? const SizedBox(
          //           width: 24,
          //           height: 24,
          //           child: CircularProgressIndicator(
          //             strokeWidth: 2,
          //             color: _darkPurple,
          //           ),
          //         )
          //       : const Icon(Icons.play_arrow),
          //   label: const SizedBox.shrink(),
          // ),

          SizedBox(
            width: 48,
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: _darkPurple,
                foregroundColor: Colors.white,
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
              ),
              onPressed:
                  isProcessing || isPlaying ? null : () => _playShape(shape),
              child: Center(
                child: isPlaying
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: _darkPurple,
                        ),
                      )
                    : const Icon(
                        Icons.play_arrow,
                        size: 24,
                      ),
              ),
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'Tocar',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),

          // Somente o proprietário pode editar ou excluir.
          if (isOwner) ...[
            const SizedBox(height: 32),
            if (state.deleteStatus == ShapeMutationStatus.processing)
              const Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(
                  color: _darkPurple,
                ),
              )
            else
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _darkPurple,
                      side: const BorderSide(
                        color: _darkPurple,
                      ),
                      minimumSize: const Size(
                        115,
                        42,
                      ),
                    ),
                    onPressed: isProcessing ? null : () => _editShape(shape),
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 18,
                    ),
                    label: const Text('Editar'),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(
                        color: Colors.red,
                      ),
                      minimumSize: const Size(
                        115,
                        42,
                      ),
                    ),
                    onPressed:
                        isProcessing ? null : () => _confirmDelete(shape),
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 18,
                    ),
                    label: const Text('Excluir'),
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }

  // Descrição do acorde.
  String _chordDescription(GuitarShape shape) {
    const noteNames = {
      'C': 'Dó',
      'D': 'Ré',
      'E': 'Mi',
      'F': 'Fá',
      'G': 'Sol',
      'A': 'Lá',
      'B': 'Si',
    };

    final chordName = shape.chordName;

    if (chordName.isEmpty) return '';

    final isMinor = chordName.endsWith('m');

    final note = isMinor
        ? chordName.substring(
            0,
            chordName.length - 1,
          )
        : chordName;

    final noteName = noteNames[note];

    if (noteName == null) {
      return chordName;
    }

    return '$noteName ${isMinor ? 'Menor' : 'Maior'}';
  }
}

// Exibe as posições das cordas abaixo do diagrama.
class _StringPositions extends StatelessWidget {
  final GuitarShape shape;

  const _StringPositions({
    required this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: shape.frets.map((fret) {
        return SizedBox(
          width: 38,
          child: Column(
            children: [
              Text(
                fret == null ? 'X' : '$fret',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
