import 'package:just_audio/just_audio.dart';
import '../models/note_model.dart';
class AudioService {
  static const int _poolSize = 6;
  final List<AudioPlayer> _players = [];
  int _poolIndex = 0;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    for (var i = 0; i < _poolSize; i++) {
      _players.add(AudioPlayer());
    }
    _initialized = true;
  }

  Future<void> playChord(List<Note> notes) async {
    for (var i = 0; i < notes.length; i++) {
      await _playNote(notes[i]);
      if (i < notes.length - 1) {
        await Future.delayed(const Duration(milliseconds: 55));
      }
    }
  }

  Future<void> playArpeggio(List<Note> notes) async {
    for (final note in notes) {
      await _playNote(note);
      await Future.delayed(const Duration(milliseconds: 320));
    }
  }

  Future<void> _playNote(Note note) async {
    final player = _players[_poolIndex % _poolSize];
    _poolIndex++;
    try {
      await player.setAsset(note.assetPath);
      unawaited(player.play());
    } catch (_) {
      // nada ainda, vou add
    }
  }

  Future<void> dispose() async {
    for (final p in _players) {
      await p.dispose();
    }
  }
}

void unawaited(Future<void> future) {}
