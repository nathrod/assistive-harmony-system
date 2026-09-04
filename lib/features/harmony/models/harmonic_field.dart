import 'chord_model.dart';

class HarmonicField {
  final String name;
  final String rootNote;
  final List<ChordModel> chords;
  final List<ChordModel> externalChords;

  const HarmonicField({
    required this.name,
    required this.rootNote,
    required this.chords,
    required this.externalChords,
  });

  List<ChordModel> allChords({bool includeExternal = false}) => [
        ...chords,
        if (includeExternal) ...externalChords,
      ];
}
