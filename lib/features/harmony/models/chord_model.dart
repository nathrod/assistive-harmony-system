import 'note_model.dart';

enum ChordType { major, minor, diminished, dominant7, major7 }
class ChordModel {
  final String name;
  final ChordType type;
  final List<Note> notes;
  final bool isExternal;

  const ChordModel({
    required this.name,
    required this.type,
    required this.notes,
    this.isExternal = false,
  });

  String get typeSymbol => switch (type) {
        ChordType.minor => 'm',
        ChordType.diminished => '°',
        ChordType.dominant7 => '7',
        ChordType.major7 => 'maj7',
        ChordType.major => '',
      };

  String get fullName => '$name$typeSymbol';

  String get notesLabel => notes.map((n) => n.displayName).join('  ');

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is ChordModel && other.name == name && other.type == type);

  @override
  int get hashCode => Object.hash(name, type);
}
