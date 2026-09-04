import 'package:flutter/foundation.dart';
import '../data/audio_service.dart';
import '../data/harmonic_fields.dart';
import '../models/chord_model.dart';
import '../models/harmonic_field.dart';

class HarmonyController extends ChangeNotifier {
  final AudioService _audioService;

  HarmonyController(this._audioService);

  HarmonicField? _selectedField;
  ChordModel? _activeChord;
  bool _showExternalChords = false;
  bool _isPlaying = false;

  HarmonicField? get selectedField => _selectedField;
  ChordModel? get activeChord => _activeChord;
  bool get showExternalChords => _showExternalChords;
  bool get isPlaying => _isPlaying;

  List<HarmonicField> get fields => harmonicFields;

  List<ChordModel> get visibleChords {
    if (_selectedField == null) return [];
    return _selectedField!.allChords(includeExternal: _showExternalChords);
  }

  void selectField(HarmonicField field) {
    _selectedField = field;
    _activeChord = null;
    _showExternalChords = false;
    notifyListeners();
  }

  void selectChord(ChordModel chord) {
    _activeChord = _activeChord == chord ? null : chord;
    notifyListeners();
  }

  void toggleExternalChords() {
    _showExternalChords = !_showExternalChords;
    if (!_showExternalChords && (_activeChord?.isExternal ?? false)) {
      _activeChord = null;
    }
    notifyListeners();
  }

  Future<void> playStrumming(ChordModel chord) async {
    if (_isPlaying) return;
    _isPlaying = true;
    notifyListeners();
    await _audioService.playChord(chord.notes);
    _isPlaying = false;
    notifyListeners();
  }
  
  Future<void> playArpeggio(ChordModel chord) async {
    if (_isPlaying) return;
    _isPlaying = true;
    notifyListeners();
    await _audioService.playArpeggio(chord.notes);
    _isPlaying = false;
    notifyListeners();
  }
}
