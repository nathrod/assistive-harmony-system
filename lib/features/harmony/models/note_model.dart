/// Representa uma nota musical no sistema de 12 semitons
/// A nomenclatura segue a notação musical internacional.
// ignore: constant_identifier_names
enum Note { C, Cs, D, Ds, E, F, Fs, G, Gs, A, As, B }

extension NoteExtension on Note {
  String get displayName => const {
        Note.C: 'C',
        Note.Cs: 'C#',
        Note.D: 'D',
        Note.Ds: 'D#',
        Note.E: 'E',
        Note.F: 'F',
        Note.Fs: 'F#',
        Note.G: 'G',
        Note.Gs: 'G#',
        Note.A: 'A',
        Note.As: 'A#',
        Note.B: 'B',
      }[this]!;

  String get assetPath => 'assets/audio/notes/${_assetName}4.wav';

  String get _assetName => const {
        Note.C: 'C',
        Note.Cs: 'Cs',
        Note.D: 'D',
        Note.Ds: 'Ds',
        Note.E: 'E',
        Note.F: 'F',
        Note.Fs: 'Fs',
        Note.G: 'G',
        Note.Gs: 'Gs',
        Note.A: 'A',
        Note.As: 'As',
        Note.B: 'B',
      }[this]!;
}
