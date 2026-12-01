import '../models/guitar_shape.dart';

enum ShapeSaveStatus {
  initial,
  saving,
  success,
  failure,
}

class ShapesState {
  static const _unset = Object();

  final String? chordName;
  final List<GuitarShape> shapes;
  final GuitarShape? selectedShape;
  final ShapeSaveStatus saveStatus;

  const ShapesState({
    this.chordName,
    this.shapes = const [],
    this.selectedShape,
    this.saveStatus = ShapeSaveStatus.initial,
  });

  ShapesState copyWith({
    String? chordName,
    List<GuitarShape>? shapes,
    Object? selectedShape = _unset,
    ShapeSaveStatus? saveStatus,
  }) {
    return ShapesState(
      chordName: chordName ?? this.chordName,
      shapes: shapes ?? this.shapes,

      selectedShape: identical(
        selectedShape,
        _unset,
      )
          ? this.selectedShape
          : selectedShape as GuitarShape?,

      saveStatus: saveStatus ?? this.saveStatus,
    );
  }
}