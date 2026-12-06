import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../models/guitar_shape.dart';
import '../widgets/guitar_shape_editor.dart';

class CreateShapeScreen extends StatefulWidget {
  final String chordName;
  final GuitarShape? shape;

  const CreateShapeScreen({
    super.key,
    required this.chordName,
    this.shape,
  });

  @override
  State<CreateShapeScreen> createState() => _CreateShapeScreenState();
}

class _CreateShapeScreenState extends State<CreateShapeScreen> {
  static const Color _primaryPurple = Color.fromARGB(255, 155, 211, 221);

  static const Color _darkPurple = Color(0xFF2D93A5);

  static const Color _background = Color(0xFFFAF8FC);

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;

  late List<int?> _frets;

  late int _baseFret;

  // Identifica se estamos criando ou editando.
  bool get _isEditing => widget.shape != null;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.shape?.name ?? '',
    );

    _frets = widget.shape != null
        ? List<int?>.from(widget.shape!.frets)
        : [null, 0, 0, 0, 0, null];

    _baseFret = widget.shape?.baseFret ?? 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  // Cria ou atualiza uma Shape.
  void _saveShape() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final bloc = context.read<ShapesBloc>();

    if (_isEditing) {
      bloc.add(
        UpdateShape(
          shape: widget.shape!,
          name: _nameController.text.trim(),
          frets: List<int?>.from(_frets),
          baseFret: _baseFret,
        ),
      );
    } else {
      bloc.add(
        SaveShape(
          chordName: widget.chordName,
          name: _nameController.text.trim(),
          frets: List<int?>.from(_frets),
          baseFret: _baseFret,
        ),
      );
    }
  }

  // Limpa o formulário para criar outra Shape.
  void _resetForm() {
    setState(() {
      _nameController.clear();

      _frets = [
        null,
        0,
        0,
        0,
        0,
        null,
      ];

      _baseFret = 1;
    });

    _formKey.currentState?.reset();
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(
        'chordShapes',
        pathParameters: {
          'chord': widget.chordName,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShapesBloc, ShapesState>(
      listenWhen: (previous, current) {
        if (_isEditing) {
          return previous.updateStatus != current.updateStatus;
        }

        return previous.saveStatus != current.saveStatus;
      },
      listener: (context, state) {
        if (_isEditing) {
          if (state.updateStatus == ShapeMutationStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Shape atualizada com sucesso.',
                ),
              ),
            );

            _goBack();
          }

          if (state.updateStatus == ShapeMutationStatus.failure) {
            _showError(
              state.errorMessage ?? 'Não foi possível atualizar a Shape.',
            );
          }
        } else {
          if (state.saveStatus == ShapeSaveStatus.success) {
            _showSuccessDialog();
          }

          if (state.saveStatus == ShapeSaveStatus.failure) {
            _showError(
              state.errorMessage ?? 'Não foi possível salvar a Shape.',
            );
          }
        }
      },
      builder: (context, state) {
        final isProcessing = state.saveStatus == ShapeSaveStatus.saving ||
            state.updateStatus == ShapeMutationStatus.processing ||
            state.deleteStatus == ShapeMutationStatus.processing;

        return Scaffold(
          backgroundColor: _background,
          appBar: AppBar(
            backgroundColor: _primaryPurple,
            foregroundColor: Colors.black87,
            centerTitle: true,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back,
              ),
              onPressed: isProcessing ? null : _goBack,
            ),
            title: Text(
              _isEditing ? 'Editar Shape' : 'Criar Shape',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  24,
                  20,
                  32,
                ),
                child: Column(
                  children: [
                    Text(
                      'Acorde: ${widget.chordName}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: _darkPurple,
                      ),
                    ),
                    const SizedBox(height: 15),
                    AbsorbPointer(
                      absorbing: isProcessing,
                      child: GuitarShapeEditor(
                        frets: _frets,
                        baseFret: _baseFret,
                        onChanged: (frets) {
                          setState(() {
                            _frets = frets;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: _nameController,
                      enabled: !isProcessing,
                      decoration: const InputDecoration(
                        labelText: 'Nome',
                        hintText: 'Ex.: Meu C',
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(
                          Icons.edit_outlined,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Informe um nome para a Shape.';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 15),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: _darkPurple,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(110, 44),
                      ),
                      onPressed: isProcessing ? null : _saveShape,
                      child: isProcessing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              _isEditing ? 'Salvar alterações' : 'Salvar',
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Dialog apresentado somente após a criação.
  Future<void> _showSuccessDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Center(
            child: Text(
              'Shape Salva',
              style: TextStyle(
                color: _darkPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          content: const Icon(
            Icons.check_circle_outline,
            size: 54,
            color: Colors.green,
          ),
          actions: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 170,
                    height: 42,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(
                          dialogContext,
                        ).pop();

                        _goBack();
                      },
                      child: const Text(
                        'Ver Biblioteca',
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 170,
                    height: 42,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: _darkPurple,
                      ),
                      onPressed: () {
                        Navigator.of(
                          dialogContext,
                        ).pop();

                        _resetForm();
                      },
                      child: const Text(
                        'Criar Outro',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
