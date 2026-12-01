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