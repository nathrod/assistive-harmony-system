import 'package:just_audio/just_audio.dart';

import '../models/note_model.dart';

class AudioService {
  static const int _poolSize = 6;

  final List<AudioPlayer> _players = [];

  bool _initialized = false;
  bool _isPlaying = false;

  // Afinação padrão do violão em números MIDI.
  // E2, A2, D3, G3, B3, E4.
  static const List<int> _guitarTuning = [
    40,
    45,
    50,
    55,
    59,
    64,
  ];

  Future<void> init() async {
    if (_initialized) return;

    for (var i = 0; i < _poolSize; i++) {
      _players.add(AudioPlayer());
    }

    _initialized = true;
  }

  // Reproduz o Strumming com intervalo fixo.
  Future<void> playChord(List<Note> notes) async {
    await _playAssets(
      notes.map((note) => note.assetPath).toList(),
      const Duration(milliseconds: 55),
    );
  }

  // Reproduz o Arpejo de acordo com o BPM.
  Future<void> playArpeggio(
    List<Note> notes, {
    required int bpm,
  }) async {
    final delayMs = (60000 / bpm).round();

    await _playAssets(
      notes.map((note) => note.assetPath).toList(),
      Duration(milliseconds: delayMs),
    );
  }

  // Reproduz as notas correspondentes a uma Shape.
  Future<void> playShape(List<int?> frets) async {
    if (frets.length != _guitarTuning.length) {
      throw ArgumentError(
        'A Shape deve possuir seis cordas.',
      );
    }

    final assets = <String>[];

    for (var i = 0; i < frets.length; i++) {
      final fret = frets[i];

      // Ignora cordas abafadas.
      if (fret == null) continue;

      if (fret < 0) {
        throw ArgumentError(
          'A posição da corda não pode ser negativa.',
        );
      }

      final midiNote = _guitarTuning[i] + fret;

      assets.add(
        _midiToAssetPath(midiNote),
      );
    }

    if (assets.isEmpty) {
      throw ArgumentError(
        'A Shape não possui cordas para reprodução.',
      );
    }

    await _playAssets(
      assets,
      const Duration(milliseconds: 55),
    );
  }

  // Converte um número MIDI em um caminho de áudio.
  String _midiToAssetPath(int midiNote) {
    final note = Note.values[midiNote % 12];

    final octave = (midiNote ~/ 12) - 1;

    return 'assets/audio/notes/${note.name}$octave.wav';
  }

  // Centraliza todas as operações de reprodução.
  Future<void> _playAssets(
    List<String> assets,
    Duration interval,
  ) async {
    if (!_initialized) {
      throw StateError(
        'O serviço de áudio não foi inicializado.',
      );
    }

    if (_isPlaying) {
      throw StateError(
        'Já existe uma reprodução em andamento.',
      );
    }

    if (assets.isEmpty) return;

    if (assets.length > _poolSize) {
      throw ArgumentError(
        'Quantidade de notas superior ao limite permitido.',
      );
    }

    _isPlaying = true;

    final players = _players.take(assets.length).toList();

    try {
      // Carrega os arquivos antes de iniciar a reprodução.
      await Future.wait(
        List.generate(
          assets.length,
          (index) => players[index].setAsset(
            assets[index],
          ),
        ),
      );

      // Inicia cada nota no intervalo correspondente.
      await Future.wait(
        List.generate(
          assets.length,
          (index) async {
            if (index > 0) {
              await Future.delayed(
                Duration(
                  milliseconds: interval.inMilliseconds * index,
                ),
              );
            }

            await players[index].play();
          },
        ),
      );
    } finally {
      try {
        // Libera os players após a reprodução.
        await Future.wait(
          players.map((player) => player.stop()),
        );
      } finally {
        _isPlaying = false;
      }
    }
  }

  Future<void> dispose() async {
    for (final player in _players) {
      await player.dispose();
    }
  }
}
