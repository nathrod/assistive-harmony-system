import '../models/chord_model.dart';
import '../models/harmonic_field.dart';
import '../models/note_model.dart';

final List<HarmonicField> harmonicFields = [
  const HarmonicField(
    name: 'C Maior',
    rootNote: 'C',
    chords: [
      ChordModel(name: 'C',  type: ChordType.major,      notes: [Note.C, Note.E, Note.G]),
      ChordModel(name: 'D', type: ChordType.minor,      notes: [Note.D, Note.F, Note.A]),
      ChordModel(name: 'E', type: ChordType.minor,      notes: [Note.E, Note.G, Note.B]),
      ChordModel(name: 'F',  type: ChordType.major,      notes: [Note.F, Note.A, Note.C]),
      ChordModel(name: 'G',  type: ChordType.major,      notes: [Note.G, Note.B, Note.D]),
      ChordModel(name: 'A', type: ChordType.minor,      notes: [Note.A, Note.C, Note.E]),
      ChordModel(name: 'B', type: ChordType.diminished, notes: [Note.B, Note.D, Note.F]),
    ],
    externalChords: [
      ChordModel(name: 'A', type: ChordType.dominant7, notes: [Note.A, Note.Cs, Note.E, Note.G], isExternal: true),
      ChordModel(name: 'E', type: ChordType.dominant7, notes: [Note.E, Note.Gs, Note.B, Note.D], isExternal: true),
      ChordModel(name: 'D', type: ChordType.dominant7, notes: [Note.D, Note.Fs, Note.A, Note.C], isExternal: true),
      ChordModel(name: 'B',  type: ChordType.major,     notes: [Note.B, Note.Ds, Note.Fs],       isExternal: true),
      ChordModel(name: 'F', type: ChordType.minor,     notes: [Note.F, Note.Gs, Note.C],        isExternal: true),
      ChordModel(name: 'A', type: ChordType.major,     notes: [Note.Gs, Note.C, Note.Ds],       isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'D Maior',
    rootNote: 'D',
    chords: [
      ChordModel(name: 'D',   type: ChordType.major,      notes: [Note.D,  Note.Fs, Note.A]),
      ChordModel(name: 'E',  type: ChordType.minor,      notes: [Note.E,  Note.G,  Note.B]),
      ChordModel(name: 'F', type: ChordType.minor,      notes: [Note.Fs, Note.A,  Note.Cs]),
      ChordModel(name: 'G',   type: ChordType.major,      notes: [Note.G,  Note.B,  Note.D]),
      ChordModel(name: 'A',   type: ChordType.major,      notes: [Note.A,  Note.Cs, Note.E]),
      ChordModel(name: 'B',  type: ChordType.minor,      notes: [Note.B,  Note.D,  Note.Fs]),
      ChordModel(name: 'C', type: ChordType.diminished, notes: [Note.Cs, Note.E,  Note.G]),
    ],
    externalChords: [
      ChordModel(name: 'B',  type: ChordType.dominant7, notes: [Note.B,  Note.Ds, Note.Fs, Note.A], isExternal: true),
      ChordModel(name: 'F', type: ChordType.dominant7, notes: [Note.Fs, Note.As, Note.Cs, Note.E], isExternal: true),
      ChordModel(name: 'E',  type: ChordType.dominant7, notes: [Note.E,  Note.Gs, Note.B,  Note.D], isExternal: true),
      ChordModel(name: 'C',   type: ChordType.major,     notes: [Note.C,  Note.E,  Note.G],          isExternal: true),
      ChordModel(name: 'B',   type: ChordType.major,     notes: [Note.B,  Note.Ds, Note.Fs],         isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'E Maior',
    rootNote: 'E',
    chords: [
      ChordModel(name: 'E',   type: ChordType.major,      notes: [Note.E,  Note.Gs, Note.B]),
      ChordModel(name: 'F', type: ChordType.minor,      notes: [Note.Fs, Note.A,  Note.Cs]),
      ChordModel(name: 'G', type: ChordType.minor,      notes: [Note.Gs, Note.B,  Note.Ds]),
      ChordModel(name: 'A',   type: ChordType.major,      notes: [Note.A,  Note.Cs, Note.E]),
      ChordModel(name: 'B',   type: ChordType.major,      notes: [Note.B,  Note.Ds, Note.Fs]),
      ChordModel(name: 'C', type: ChordType.minor,      notes: [Note.Cs, Note.E,  Note.Gs]),
      ChordModel(name: 'D', type: ChordType.diminished, notes: [Note.Ds, Note.Fs, Note.A]),
    ],
    externalChords: [
      ChordModel(name: 'C', type: ChordType.dominant7, notes: [Note.Cs, Note.F,  Note.Gs, Note.B],  isExternal: true),
      ChordModel(name: 'G', type: ChordType.dominant7, notes: [Note.Gs, Note.C,  Note.Ds, Note.Fs], isExternal: true),
      ChordModel(name: 'F', type: ChordType.dominant7, notes: [Note.Fs, Note.As, Note.Cs, Note.E],  isExternal: true),
      ChordModel(name: 'D',   type: ChordType.major,     notes: [Note.D,  Note.Fs, Note.A],           isExternal: true),
      ChordModel(name: 'C',   type: ChordType.major,     notes: [Note.C,  Note.E,  Note.G],           isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'F Maior',
    rootNote: 'F',
    chords: [
      ChordModel(name: 'F',   type: ChordType.major,      notes: [Note.F,  Note.A,  Note.C]),
      ChordModel(name: 'G',  type: ChordType.minor,      notes: [Note.G,  Note.As, Note.D]),
      ChordModel(name: 'A',  type: ChordType.minor,      notes: [Note.A,  Note.C,  Note.E]),
      ChordModel(name: 'B',  type: ChordType.major,      notes: [Note.As, Note.D,  Note.F]),
      ChordModel(name: 'C',   type: ChordType.major,      notes: [Note.C,  Note.E,  Note.G]),
      ChordModel(name: 'D',  type: ChordType.minor,      notes: [Note.D,  Note.F,  Note.A]),
      ChordModel(name: 'E',  type: ChordType.diminished, notes: [Note.E,  Note.G,  Note.As]),
    ],
    externalChords: [
      ChordModel(name: 'D',  type: ChordType.dominant7, notes: [Note.D,  Note.Fs, Note.A,  Note.C],  isExternal: true),
      ChordModel(name: 'A',  type: ChordType.dominant7, notes: [Note.A,  Note.Cs, Note.E,  Note.G],  isExternal: true),
      ChordModel(name: 'G',  type: ChordType.dominant7, notes: [Note.G,  Note.B,  Note.D,  Note.F],  isExternal: true),
      ChordModel(name: 'E',  type: ChordType.major,     notes: [Note.Ds, Note.G,  Note.As],          isExternal: true),
      ChordModel(name: 'D',  type: ChordType.major,     notes: [Note.Cs, Note.F,  Note.Gs],          isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'G Maior',
    rootNote: 'G',
    chords: [
      ChordModel(name: 'G',   type: ChordType.major,      notes: [Note.G,  Note.B,  Note.D]),
      ChordModel(name: 'A',  type: ChordType.minor,      notes: [Note.A,  Note.C,  Note.E]),
      ChordModel(name: 'B',  type: ChordType.minor,      notes: [Note.B,  Note.D,  Note.Fs]),
      ChordModel(name: 'C',   type: ChordType.major,      notes: [Note.C,  Note.E,  Note.G]),
      ChordModel(name: 'D',   type: ChordType.major,      notes: [Note.D,  Note.Fs, Note.A]),
      ChordModel(name: 'E',  type: ChordType.minor,      notes: [Note.E,  Note.G,  Note.B]),
      ChordModel(name: 'F', type: ChordType.diminished, notes: [Note.Fs, Note.A,  Note.C]),
    ],
    externalChords: [
      ChordModel(name: 'E',  type: ChordType.dominant7, notes: [Note.E,  Note.Gs, Note.B,  Note.D], isExternal: true),
      ChordModel(name: 'B',  type: ChordType.dominant7, notes: [Note.B,  Note.Ds, Note.Fs, Note.A], isExternal: true),
      ChordModel(name: 'A',  type: ChordType.dominant7, notes: [Note.A,  Note.Cs, Note.E,  Note.G], isExternal: true),
      ChordModel(name: 'F',   type: ChordType.major,     notes: [Note.F,  Note.A,  Note.C],          isExternal: true),
      ChordModel(name: 'E',   type: ChordType.major,     notes: [Note.E,  Note.Gs, Note.B],          isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'A Maior',
    rootNote: 'A',
    chords: [
      ChordModel(name: 'A',   type: ChordType.major,      notes: [Note.A,  Note.Cs, Note.E]),
      ChordModel(name: '',  type: ChordType.minor,      notes: [Note.B,  Note.D,  Note.Fs]),
      ChordModel(name: 'C', type: ChordType.minor,      notes: [Note.Cs, Note.E,  Note.Gs]),
      ChordModel(name: 'D',   type: ChordType.major,      notes: [Note.D,  Note.Fs, Note.A]),
      ChordModel(name: 'E',   type: ChordType.major,      notes: [Note.E,  Note.Gs, Note.B]),
      ChordModel(name: 'F', type: ChordType.minor,      notes: [Note.Fs, Note.A,  Note.Cs]),
      ChordModel(name: 'G', type: ChordType.diminished, notes: [Note.Gs, Note.B,  Note.D]),
    ],
    externalChords: [
      ChordModel(name: 'F', type: ChordType.dominant7, notes: [Note.Fs, Note.As, Note.Cs, Note.E], isExternal: true),
      ChordModel(name: 'C', type: ChordType.dominant7, notes: [Note.Cs, Note.F,  Note.Gs, Note.B], isExternal: true),
      ChordModel(name: 'B',  type: ChordType.dominant7, notes: [Note.B,  Note.Ds, Note.Fs, Note.A], isExternal: true),
      ChordModel(name: 'G',   type: ChordType.major,     notes: [Note.G,  Note.B,  Note.D],          isExternal: true),
      ChordModel(name: 'F',   type: ChordType.major,     notes: [Note.F,  Note.A,  Note.C],          isExternal: true),
    ],
  ),

  const HarmonicField(
    name: 'B Maior',
    rootNote: 'B',
    chords: [
      ChordModel(name: 'B',   type: ChordType.major,      notes: [Note.B,  Note.Ds, Note.Fs]),
      ChordModel(name: 'C', type: ChordType.minor,      notes: [Note.Cs, Note.E,  Note.Gs]),
      ChordModel(name: 'D', type: ChordType.minor,      notes: [Note.Ds, Note.Fs, Note.As]),
      ChordModel(name: 'E',   type: ChordType.major,      notes: [Note.E,  Note.Gs, Note.B]),
      ChordModel(name: 'F',  type: ChordType.major,      notes: [Note.Fs, Note.As, Note.Cs]),
      ChordModel(name: 'G', type: ChordType.minor,      notes: [Note.Gs, Note.B,  Note.Ds]),
      ChordModel(name: 'A', type: ChordType.diminished, notes: [Note.As, Note.Cs, Note.E]),
    ],
    externalChords: [
      ChordModel(name: 'G', type: ChordType.dominant7, notes: [Note.Gs, Note.C,  Note.Ds, Note.Fs], isExternal: true),
      ChordModel(name: 'D', type: ChordType.dominant7, notes: [Note.Ds, Note.G,  Note.As, Note.Cs], isExternal: true),
      ChordModel(name: 'C', type: ChordType.dominant7, notes: [Note.Cs, Note.F,  Note.Gs, Note.B],  isExternal: true),
      ChordModel(name: 'A',   type: ChordType.major,     notes: [Note.A,  Note.Cs, Note.E],           isExternal: true),
      ChordModel(name: 'G',   type: ChordType.major,     notes: [Note.G,  Note.B,  Note.D],           isExternal: true),
    ],
  ),
];