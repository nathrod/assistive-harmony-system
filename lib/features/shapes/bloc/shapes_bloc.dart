import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/shape_provider.dart';
import '../models/guitar_shape.dart';
import 'shapes_event.dart';
import 'shapes_state.dart';

class ShapesBloc extends Bloc<ShapesEvent, ShapesState> {
  final ShapeProvider shapeProvider;

  ShapesBloc({
    required this.shapeProvider,
  }) : super(const ShapesState()) {
    on<LoadShapesForChord>(
      _onLoadShapesForChord,
    );

    on<LoadShapeDetails>(
      _onLoadShapeDetails,
    );

    on<SaveShape>(
      _onSaveShape,
    );
  }

  void _onLoadShapesForChord(
    LoadShapesForChord event,
    Emitter<ShapesState> emit,
  ) {
    final shapes = shapeProvider.getShapesForChord(
      event.chordName,
    );

    emit(
      state.copyWith(
        chordName: event.chordName,
        shapes: shapes,
        selectedShape: null,
        saveStatus: ShapeSaveStatus.initial,
      ),
    );
  }

  void _onLoadShapeDetails(
    LoadShapeDetails event,
    Emitter<ShapesState> emit,
  ) {
    final shape = shapeProvider.getShapeById(
      event.shapeId,
    );

    emit(
      state.copyWith(
        selectedShape: shape,
      ),
    );
  }

  void _onSaveShape(
    SaveShape event,
    Emitter<ShapesState> emit,
  ) {
    emit(
      state.copyWith(
        saveStatus: ShapeSaveStatus.saving,
      ),
    );

    try {
      if (event.name.trim().isEmpty ||
          event.frets.length != 6) {
        emit(
          state.copyWith(
            saveStatus: ShapeSaveStatus.failure,
          ),
        );

        return;
      }

      final shape = GuitarShape(
        id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
        chordName: event.chordName,
        name: event.name.trim(),
        positionLabel: event.baseFret == 1
            ? 'Personalizada'
            : '${event.baseFret}ª casa',
        frets: List<int?>.from(
          event.frets,
        ),
        baseFret: event.baseFret,
      );

      shapeProvider.addShape(shape);

      final updatedShapes =
          shapeProvider.getShapesForChord(
        event.chordName,
      );

      emit(
        state.copyWith(
          chordName: event.chordName,
          shapes: updatedShapes,
          selectedShape: shape,
          saveStatus: ShapeSaveStatus.success,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          saveStatus: ShapeSaveStatus.failure,
        ),
      );
    }
  }
}