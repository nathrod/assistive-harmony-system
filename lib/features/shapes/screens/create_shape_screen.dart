import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/shapes_bloc.dart';
import '../bloc/shapes_event.dart';
import '../bloc/shapes_state.dart';
import '../widgets/guitar_shape_editor.dart';

class CreateShapeScreen extends StatefulWidget {
  final String chordName;

  const CreateShapeScreen({
    super.key,
    required this.chordName,
  });

  @override
  State<CreateShapeScreen> createState() =>
      _CreateShapeScreenState();
}

class _CreateShapeScreenState
    extends State<CreateShapeScreen> {
  static const Color _primaryPurple =
      Color.fromARGB(255, 155, 211, 221);

  static const Color _darkPurple =
      Color(0xFF2D93A5);

  static const Color _background =
      Color(0xFFFAF8FC);

  final _formKey =
      GlobalKey<FormState>();

  final _nameController =
      TextEditingController();

  List<int?> _frets = [
    null,
    0,
    0,
    0,
    0,
    null,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveShape() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<ShapesBloc>().add(
          SaveShape(
            chordName: widget.chordName,
            name: _nameController.text,
            frets: _frets,
          ),
        );
  }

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
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<
        ShapesBloc,
        ShapesState>(
      listenWhen: (previous, current) {
        return previous.saveStatus !=
            current.saveStatus;
      },
      listener: (context, state) {
        if (state.saveStatus ==
            ShapeSaveStatus.success) {
          _showSuccessDialog();
        }

        if (state.saveStatus ==
            ShapeSaveStatus.failure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                'Não foi possível salvar a shape.',
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: _background,

        appBar: AppBar(
          backgroundColor:
              _primaryPurple,
          foregroundColor:
              Colors.black87,
          centerTitle: true,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
            ),
            onPressed: () {
              context.pop();
            },
          ),
          title: const Text(
            'Criar Shape',
            style: TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.w500,
            ),
          ),
        ),

        body: SafeArea(
          child: Form(
            key: _formKey,
            child:
                SingleChildScrollView(
              padding:
                  const EdgeInsets.fromLTRB(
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
                      fontWeight:
                          FontWeight.w600,
                      color: _darkPurple,
                    ),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  GuitarShapeEditor(
                    frets: _frets,
                    onChanged: (frets) {
                      setState(() {
                        _frets = frets;
                      });
                    },
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  TextFormField(
                    controller:
                        _nameController,
                    decoration:
                        const InputDecoration(
                      labelText: 'Nome',
                      hintText:
                          'Ex.: Meu C',
                      border:
                          OutlineInputBorder(),
                      suffixIcon: Icon(
                        Icons.edit_outlined,
                      ),
                    ),
                    validator: (value) {
                      if (value == null ||
                          value
                              .trim()
                              .isEmpty) {
                        return 'Informe um nome para a shape.';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  BlocBuilder<
                      ShapesBloc,
                      ShapesState>(
                    buildWhen:
                        (previous, current) {
                      return previous
                              .saveStatus !=
                          current.saveStatus;
                    },
                    builder:
                        (context, state) {
                      final saving =
                          state.saveStatus ==
                              ShapeSaveStatus
                                  .saving;

                      return FilledButton(
                        style:
                            FilledButton.styleFrom(
                          backgroundColor:
                              _darkPurple,
                          foregroundColor:
                              Colors.white,
                          minimumSize:
                              const Size( 110, 44, ),
                        ),
                        onPressed:
                            saving
                                ? null
                                : _saveShape,
                        child: saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'Salvar',
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),

        // bottomNavigationBar:
        //     const AppBottomNavigationBar(
        //   currentItem:
        //       AppNavigationItem.shapes,
        // ),
      ),
    );
  }

  Future<void> _showSuccessDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Center(
            child: Text(
              'Shape Salvo',
              style: TextStyle(
                color: _darkPurple,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
          content: const Icon(
            Icons.check_circle_outline,
            size: 54,
            color: Colors.green,
          ),

          //DAQUI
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

                        context.goNamed(
                          'chordShapes',
                          pathParameters: {
                            'chord': widget.chordName,
                          },
                        );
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