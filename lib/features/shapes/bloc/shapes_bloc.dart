import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../harmony/data/audio_service.dart';
import '../../login/bloc/auth_bloc.dart';
import '../data/shape_provider.dart';
import '../models/guitar_shape.dart';
import 'shapes_event.dart';
import 'shapes_state.dart';

class ShapesBloc extends Bloc<ShapesEvent, ShapesState> {
  final ShapeProvider shapeProvider;
  final AuthBloc authBloc;
  final AudioService audioService;

  late final StreamSubscription<String?> _authSubscription;

  String? _observedUserId;

  int _sessionVersion = 0;
  int _listRequest = 0;
  int _detailRequest = 0;

  String? _requestedDetailId;

  ShapesBloc({
    required this.shapeProvider,
    required this.authBloc,
    required this.audioService,
  }) : super(const ShapesState()) {
    on<LoadShapesForChord>(_onLoadShapesForChord);
    on<LoadShapeDetails>(_onLoadShapeDetails);
    on<SaveShape>(_onSaveShape);
    on<ShapesSessionChanged>(_onSessionChanged);
    on<UpdateShape>(_onUpdateShape);
    on<DeleteShape>(_onDeleteShape);
    on<PlayShape>(_onPlayShape);

    _observedUserId = _currentUserId;

    _authSubscription = authBloc.stream
        .map((state) => state.user?.uid)
        .distinct()
        .listen((userId) {
      if (userId != _observedUserId && !isClosed) {
        _observedUserId = userId;
        _sessionVersion++;

        add(const ShapesSessionChanged());
      }
    });
  }

  // Retorna o UID do usuário autenticado.
  String? get _currentUserId => authBloc.state.user?.uid;

  // Verifica se existe uma operação de escrita em andamento.
  bool get _isMutating =>
      state.saveStatus == ShapeSaveStatus.saving ||
      state.updateStatus == ShapeMutationStatus.processing ||
      state.deleteStatus == ShapeMutationStatus.processing;

  // Verifica se a sessão permanece a mesma
  // após uma operação assíncrona.
  bool _sameSession(String? userId, int version) {
    return _currentUserId == userId && _sessionVersion == version;
  }

  // Limpa os dados quando a sessão é alterada.
  void _onSessionChanged(
    ShapesSessionChanged event,
    Emitter<ShapesState> emit,
  ) {
    final chordName = state.chordName;
    final detailId = _requestedDetailId;

    _listRequest++;
    _detailRequest++;

    emit(const ShapesState());

    if (chordName != null) {
      add(LoadShapesForChord(chordName));
    }

    if (detailId != null) {
      add(LoadShapeDetails(detailId));
    }
  }

  // Consulta as Shapes públicas e privadas do acorde.
  Future<void> _onLoadShapesForChord(
    LoadShapesForChord event,
    Emitter<ShapesState> emit,
  ) async {
    final userId = _currentUserId;
    final version = _sessionVersion;
    final request = ++_listRequest;

    emit(
      state.copyWith(
        chordName: event.chordName,
        shapes: const [],
        listStatus: ShapeLoadStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final shapes = await shapeProvider.fetchShapesForChord(
        event.chordName,
        userId: userId,
      );

      if (!_sameSession(userId, version) || request != _listRequest) {
        return;
      }

      emit(
        state.copyWith(
          shapes: shapes,
          listStatus: ShapeLoadStatus.success,
        ),
      );
    } catch (_) {
      if (!_sameSession(userId, version) || request != _listRequest) {
        return;
      }

      emit(
        state.copyWith(
          shapes: const [],
          listStatus: ShapeLoadStatus.failure,
          errorMessage: 'Não foi possível carregar as Shapes.',
        ),
      );
    }
  }

  // Consulta os detalhes de uma Shape.
  Future<void> _onLoadShapeDetails(
    LoadShapeDetails event,
    Emitter<ShapesState> emit,
  ) async {
    final userId = _currentUserId;
    final version = _sessionVersion;
    final request = ++_detailRequest;

    _requestedDetailId = event.shapeId;

    emit(
      state.copyWith(
        selectedShape: null,
        detailStatus: ShapeLoadStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final shape = await shapeProvider.fetchShapeById(
        event.shapeId,
        userId: userId,
      );

      if (!_sameSession(userId, version) || request != _detailRequest) {
        return;
      }

      if (shape == null) {
        emit(
          state.copyWith(
            detailStatus: ShapeLoadStatus.failure,
            errorMessage: 'Shape não encontrada.',
          ),
        );

        return;
      }

      emit(
        state.copyWith(
          selectedShape: shape,
          detailStatus: ShapeLoadStatus.success,
        ),
      );
    } catch (_) {
      if (!_sameSession(userId, version) || request != _detailRequest) {
        return;
      }

      emit(
        state.copyWith(
          detailStatus: ShapeLoadStatus.failure,
          errorMessage: 'Não foi possível carregar a Shape.',
        ),
      );
    }
  }

  // CREATE: Salva uma Shape personalizada no Firestore.
  Future<void> _onSaveShape(
    SaveShape event,
    Emitter<ShapesState> emit,
  ) async {
    if (_isMutating) return;

    final userId = _currentUserId;
    final version = _sessionVersion;

    if (userId == null) {
      emit(
        state.copyWith(
          saveStatus: ShapeSaveStatus.failure,
          errorMessage: 'Entre na sua conta para criar Shapes.',
        ),
      );

      return;
    }

    emit(
      state.copyWith(
        saveStatus: ShapeSaveStatus.saving,
        errorMessage: null,
      ),
    );

    try {
      if (event.name.trim().isEmpty ||
          event.frets.length != 6 ||
          event.baseFret < 1) {
        emit(
          state.copyWith(
            saveStatus: ShapeSaveStatus.failure,
            errorMessage: 'Informe os dados corretamente.',
          ),
        );

        return;
      }

      final shape = GuitarShape(
        id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
        chordName: event.chordName,
        name: event.name.trim(),
        positionLabel:
            event.baseFret == 1 ? 'Personalizada' : '${event.baseFret}ª casa',
        frets: List<int?>.from(event.frets),
        baseFret: event.baseFret,
        ownerId: userId,
      );

      await shapeProvider.saveUserShape(
        userId: userId,
        shape: shape,
      );

      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          saveStatus: ShapeSaveStatus.success,
        ),
      );

      // Atualiza a listagem após salvar.
      if (state.chordName == event.chordName || state.chordName == null) {
        add(LoadShapesForChord(event.chordName));
      }
    } catch (_) {
      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          saveStatus: ShapeSaveStatus.failure,
          errorMessage: 'Não foi possível salvar a Shape.',
        ),
      );
    }
  }

  // UPDATE: Atualiza uma Shape personalizada existente.
  Future<void> _onUpdateShape(
    UpdateShape event,
    Emitter<ShapesState> emit,
  ) async {
    if (_isMutating) return;

    final userId = _currentUserId;
    final version = _sessionVersion;

    // Verifica se o usuário é proprietário da Shape.
    if (userId == null || event.shape.ownerId != userId) {
      emit(
        state.copyWith(
          updateStatus: ShapeMutationStatus.failure,
          errorMessage: 'Você não pode editar esta Shape.',
        ),
      );

      return;
    }

    emit(
      state.copyWith(
        updateStatus: ShapeMutationStatus.processing,
        errorMessage: null,
      ),
    );

    try {
      if (event.name.trim().isEmpty ||
          event.frets.length != 6 ||
          event.baseFret < 1) {
        emit(
          state.copyWith(
            updateStatus: ShapeMutationStatus.failure,
            errorMessage: 'Informe os dados corretamente.',
          ),
        );

        return;
      }

      // Preserva o ID, o acorde e o proprietário.
      final updatedShape = GuitarShape(
        id: event.shape.id,
        chordName: event.shape.chordName,
        name: event.name.trim(),
        positionLabel:
            event.baseFret == 1 ? 'Personalizada' : '${event.baseFret}ª casa',
        frets: List<int?>.from(event.frets),
        baseFret: event.baseFret,
        ownerId: userId,
      );

      await shapeProvider.updateUserShape(
        userId: userId,
        shape: updatedShape,
      );

      if (!_sameSession(userId, version)) {
        return;
      }

      // Atualiza os detalhes caso a Shape esteja selecionada.
      if (_requestedDetailId == updatedShape.id) {
        _detailRequest++;

        emit(
          state.copyWith(
            selectedShape: updatedShape,
            detailStatus: ShapeLoadStatus.success,
            updateStatus: ShapeMutationStatus.success,
          ),
        );
      } else {
        emit(
          state.copyWith(
            updateStatus: ShapeMutationStatus.success,
          ),
        );
      }

      // Atualiza a listagem após a edição.
      if (state.chordName == updatedShape.chordName) {
        add(LoadShapesForChord(updatedShape.chordName));
      }
    } catch (_) {
      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          updateStatus: ShapeMutationStatus.failure,
          errorMessage: 'Não foi possível atualizar a Shape.',
        ),
      );
    }
  }

  // DELETE: Exclui uma Shape personalizada.
  Future<void> _onDeleteShape(
    DeleteShape event,
    Emitter<ShapesState> emit,
  ) async {
    if (_isMutating) return;

    final userId = _currentUserId;
    final version = _sessionVersion;

    // Verifica se o usuário é proprietário da Shape.
    if (userId == null || event.shape.ownerId != userId) {
      emit(
        state.copyWith(
          deleteStatus: ShapeMutationStatus.failure,
          errorMessage: 'Você não pode excluir esta Shape.',
        ),
      );

      return;
    }

    emit(
      state.copyWith(
        deleteStatus: ShapeMutationStatus.processing,
        errorMessage: null,
      ),
    );

    try {
      await shapeProvider.deleteUserShape(
        userId: userId,
        shape: event.shape,
      );

      if (!_sameSession(userId, version)) {
        return;
      }

      // Remove a Shape selecionada após a exclusão.
      if (_requestedDetailId == event.shape.id) {
        _detailRequest++;
        _requestedDetailId = null;

        emit(
          state.copyWith(
            selectedShape: null,
            detailStatus: ShapeLoadStatus.initial,
            deleteStatus: ShapeMutationStatus.success,
          ),
        );
      } else {
        emit(
          state.copyWith(
            deleteStatus: ShapeMutationStatus.success,
          ),
        );
      }

      // Atualiza a listagem após a exclusão.
      if (state.chordName == event.shape.chordName) {
        add(LoadShapesForChord(event.shape.chordName));
      }
    } catch (_) {
      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          deleteStatus: ShapeMutationStatus.failure,
          errorMessage: 'Não foi possível excluir a Shape.',
        ),
      );
    }
  }

  // Reproduz as notas correspondentes às cordas da Shape.
  Future<void> _onPlayShape(
    PlayShape event,
    Emitter<ShapesState> emit,
  ) async {
    if (_isMutating || state.playbackStatus == ShapePlaybackStatus.playing) {
      return;
    }

    final userId = _currentUserId;
    final version = _sessionVersion;

    // Shapes particulares só podem ser acessadas
    // pelo respectivo proprietário.
    if (event.shape.isCustom && event.shape.ownerId != userId) {
      emit(
        state.copyWith(
          playbackStatus: ShapePlaybackStatus.failure,
          playbackErrorMessage: 'Shape não disponível.',
        ),
      );

      return;
    }

    emit(
      state.copyWith(
        playbackStatus: ShapePlaybackStatus.playing,
        playbackErrorMessage: null,
      ),
    );

    try {
      await audioService.playShape(
        event.shape.frets,
      );

      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          playbackStatus: ShapePlaybackStatus.success,
        ),
      );
    } catch (_) {
      if (!_sameSession(userId, version)) {
        return;
      }

      emit(
        state.copyWith(
          playbackStatus: ShapePlaybackStatus.failure,
          playbackErrorMessage: 'Não foi possível reproduzir a Shape.',
        ),
      );
    }
  }

  // Encerra o monitoramento da sessão ao destruir o BLoC.
  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    await super.close();
  }
}
