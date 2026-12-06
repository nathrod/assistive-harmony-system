import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/audio_service.dart';
import '../data/harmonic_field_provider.dart';
import 'harmony_event.dart';
import 'harmony_state.dart';

class HarmonyBloc extends Bloc<HarmonyEvent, HarmonyState> {
  final HarmonicFieldProvider harmonicFieldProvider;
  final AudioService audioService;

  HarmonyBloc({
    required this.harmonicFieldProvider,
    required this.audioService,
  }) : super(const HarmonyState()) {
    on<LoadHarmonyFields>(_onLoadHarmonyFields);
    on<SelectField>(_onSelectField);
    on<SelectChord>(_onSelectChord);
    on<ToggleExternalChords>(_onToggleExternalChords);
    on<PlayStrumming>(_onPlayStrumming);
    on<PlayArpeggio>(_onPlayArpeggio);
    on<ChangeBpm>(_onChangeBpm);
  }

  void _onLoadHarmonyFields(
    LoadHarmonyFields event,
    Emitter<HarmonyState> emit,
  ) {
    final fields = harmonicFieldProvider.getFields();

    emit(
      state.copyWith(
        fields: fields,
      ),
    );
  }

  void _onSelectField(
    SelectField event,
    Emitter<HarmonyState> emit,
  ) {
    emit(
      state.copyWith(
        selectedField: event.field,
        activeChord: null,
        showExternalChords: false,
      ),
    );
  }

  void _onSelectChord(
    SelectChord event,
    Emitter<HarmonyState> emit,
  ) {
    final selectedChord = state.activeChord == event.chord ? null : event.chord;

    emit(
      state.copyWith(
        activeChord: selectedChord,
      ),
    );
  }

  void _onToggleExternalChords(
    ToggleExternalChords event,
    Emitter<HarmonyState> emit,
  ) {
    final showExternalChords = !state.showExternalChords;

    final activeChord =
        !showExternalChords && state.activeChord?.isExternal == true
            ? null
            : state.activeChord;

    emit(
      state.copyWith(
        showExternalChords: showExternalChords,
        activeChord: activeChord,
      ),
    );
  }

  // Reproduz o Strumming independentemente do BPM.
  Future<void> _onPlayStrumming(
    PlayStrumming event,
    Emitter<HarmonyState> emit,
  ) async {
    if (state.isPlaying) return;

    emit(
      state.copyWith(
        isPlaying: true,
        playbackErrorMessage: null,
      ),
    );

    String? errorMessage;

    try {
      await audioService.playChord(
        event.chord.notes,
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      errorMessage = 'Não foi possível reproduzir o Strumming.';
    } finally {
      emit(
        state.copyWith(
          isPlaying: false,
          playbackErrorMessage: errorMessage,
        ),
      );
    }
  }

  // Reproduz o Arpejo utilizando o BPM selecionado.
  Future<void> _onPlayArpeggio(
    PlayArpeggio event,
    Emitter<HarmonyState> emit,
  ) async {
    if (state.isPlaying) return;

    emit(
      state.copyWith(
        isPlaying: true,
        playbackErrorMessage: null,
      ),
    );

    String? errorMessage;

    try {
      await audioService.playArpeggio(
        event.chord.notes,
        bpm: state.bpm,
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      errorMessage = 'Não foi possível reproduzir o Arpejo.';
    } finally {
      emit(
        state.copyWith(
          isPlaying: false,
          playbackErrorMessage: errorMessage,
        ),
      );
    }
  }

  // Atualiza o BPM mantendo os limites permitidos.
  void _onChangeBpm(
    ChangeBpm event,
    Emitter<HarmonyState> emit,
  ) {
    final bpm = event.bpm.clamp(60, 140);

    emit(
      state.copyWith(
        bpm: bpm,
      ),
    );
  }
}
