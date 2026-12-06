import '../models/guitar_shape.dart';

enum ShapeSaveStatus {
  initial,
  saving,
  success,
  failure,
}

enum ShapeLoadStatus {
  initial,
  loading,
  success,
  failure,
}

enum ShapeMutationStatus {
  initial,
  processing,
  success,
  failure,
}

class ShapesState {
  static const _unset = Object();

  final String? chordName;
  final List<GuitarShape> shapes;
  final GuitarShape? selectedShape;

  final ShapeSaveStatus saveStatus;
  final ShapeLoadStatus listStatus;
  final ShapeLoadStatus detailStatus;

  final ShapeMutationStatus updateStatus;
  final ShapeMutationStatus deleteStatus;

  final String? errorMessage;

  const ShapesState({
    this.chordName,
    this.shapes = const [],
    this.selectedShape,
    this.saveStatus = ShapeSaveStatus.initial,
    this.listStatus = ShapeLoadStatus.initial,
    this.detailStatus = ShapeLoadStatus.initial,
    this.updateStatus = ShapeMutationStatus.initial,
    this.deleteStatus = ShapeMutationStatus.initial,
    this.errorMessage,
  });

  ShapesState copyWith({
    String? chordName,
    List<GuitarShape>? shapes,
    Object? selectedShape = _unset,
    ShapeSaveStatus? saveStatus,
    ShapeLoadStatus? listStatus,
    ShapeLoadStatus? detailStatus,
    ShapeMutationStatus? updateStatus,
    ShapeMutationStatus? deleteStatus,
    Object? errorMessage = _unset,
  }) {
    return ShapesState(
      chordName: chordName ?? this.chordName,
      shapes: shapes ?? this.shapes,
      selectedShape: identical(selectedShape, _unset)
          ? this.selectedShape
          : selectedShape as GuitarShape?,
      saveStatus: saveStatus ?? this.saveStatus,
      listStatus: listStatus ?? this.listStatus,
      detailStatus: detailStatus ?? this.detailStatus,
      updateStatus: updateStatus ?? this.updateStatus,
      deleteStatus: deleteStatus ?? this.deleteStatus,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }
}
