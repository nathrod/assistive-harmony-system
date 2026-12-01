import '../models/guitar_shape.dart';

class ShapeProvider {
  final List<GuitarShape> _shapes = [
    const GuitarShape(
      id: 'c_open',
      chordName: 'C',
      name: 'C aberto',
      positionLabel: 'Aberto',
      frets: [
        null,
        3,
        2,
        0,
        1,
        0,
      ],
    ),

    const GuitarShape(
      id: 'c_barre_3',
      chordName: 'C',
      name: 'C com pestana na 3ª casa',
      positionLabel: '3ª casa',
      baseFret: 3,
      frets: [
        null,
        3,
        5,
        5,
        5,
        3,
      ],
    ),

    const GuitarShape(
      id: 'c_barre_8',
      chordName: 'C',
      name: 'C com pestana na 8ª casa',
      positionLabel: '8ª casa',
      baseFret: 8,
      frets: [
        8,
        10,
        10,
        9,
        8,
        8,
      ],
    ),
  ];

  List<GuitarShape> getShapesForChord(
    String chordName,
  ) {
    return _shapes
        .where(
          (shape) => shape.chordName == chordName,
        )
        .toList();
  }

  GuitarShape? getShapeById(
    String id,
  ) {
    for (final shape in _shapes) {
      if (shape.id == id) {
        return shape;
      }
    }

    return null;
  }

  void addShape(
    GuitarShape shape,
  ) {
    _shapes.add(shape);
  }
}