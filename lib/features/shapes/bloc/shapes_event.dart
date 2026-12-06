import '../models/guitar_shape.dart';

sealed class ShapesEvent {
  const ShapesEvent();
}

final class LoadShapesForChord extends ShapesEvent {
  final String chordName;

  const LoadShapesForChord(this.chordName);
}

final class LoadShapeDetails extends ShapesEvent {
  final String shapeId;

  const LoadShapeDetails(this.shapeId);
}

final class SaveShape extends ShapesEvent {
  final String chordName;
  final String name;
  final List<int?> frets;
  final int baseFret;

  const SaveShape({
    required this.chordName,
    required this.name,
    required this.frets,
    this.baseFret = 1,
  });
}

final class ShapesSessionChanged extends ShapesEvent {
  const ShapesSessionChanged();
}

final class UpdateShape extends ShapesEvent {
  final GuitarShape shape;
  final String name;
  final List<int?> frets;
  final int baseFret;

  const UpdateShape({
    required this.shape,
    required this.name,
    required this.frets,
    required this.baseFret,
  });
}

final class DeleteShape extends ShapesEvent {
  final GuitarShape shape;

  const DeleteShape({
    required this.shape,
  });
}

final class PlayShape extends ShapesEvent {
  final GuitarShape shape;

  const PlayShape({
    required this.shape,
  });
}
