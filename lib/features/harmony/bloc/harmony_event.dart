import '../models/chord_model.dart';
import '../models/harmonic_field.dart';

sealed class HarmonyEvent {
  const HarmonyEvent();
}

final class LoadHarmonyFields extends HarmonyEvent {
  const LoadHarmonyFields();
}

final class SelectField extends HarmonyEvent {
  final HarmonicField field;
  const SelectField(this.field);
}

final class SelectChord extends HarmonyEvent {
  final ChordModel chord;
  const SelectChord(this.chord);
}

final class ToggleExternalChords extends HarmonyEvent {
  const ToggleExternalChords();
}

final class PlayStrumming extends HarmonyEvent {
  final ChordModel chord;
  const PlayStrumming(this.chord);
}

final class PlayArpeggio extends HarmonyEvent {
  final ChordModel chord;
  const PlayArpeggio(this.chord);
}

final class ChangeBpm extends HarmonyEvent {
  final int bpm;
  const ChangeBpm(this.bpm);
}