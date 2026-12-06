import '../models/chord_model.dart';
import '../models/harmonic_field.dart';

class HarmonyState {
  static const _unset = Object();

  final List<HarmonicField> fields;
  final HarmonicField? selectedField;
  final ChordModel? activeChord;
  final bool showExternalChords;
  final bool isPlaying;
  final int bpm;

  final String? playbackErrorMessage;

  const HarmonyState({
    this.fields = const [],
    this.selectedField,
    this.activeChord,
    this.showExternalChords = false,
    this.isPlaying = false,
    this.bpm = 100,
    this.playbackErrorMessage,
  });

  List<ChordModel> get visibleChords {
    if (selectedField == null) {
      return [];
    }

    return selectedField!.allChords(
      includeExternal: showExternalChords,
    );
  }

  HarmonyState copyWith({
    List<HarmonicField>? fields,
    Object? selectedField = _unset,
    Object? activeChord = _unset,
    bool? showExternalChords,
    bool? isPlaying,
    int? bpm,
    Object? playbackErrorMessage = _unset,
  }) {
    return HarmonyState(
      fields: fields ?? this.fields,
      selectedField: identical(selectedField, _unset)
          ? this.selectedField
          : selectedField as HarmonicField?,
      activeChord: identical(activeChord, _unset)
          ? this.activeChord
          : activeChord as ChordModel?,
      showExternalChords: showExternalChords ?? this.showExternalChords,
      isPlaying: isPlaying ?? this.isPlaying,
      bpm: bpm ?? this.bpm,
      playbackErrorMessage: identical(playbackErrorMessage, _unset)
          ? this.playbackErrorMessage
          : playbackErrorMessage as String?,
    );
  }
}
