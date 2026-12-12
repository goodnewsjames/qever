import 'package:hive/hive.dart';
import 'package:qever/features/notes/models/note.dart';

class HiveService {
  late final Box _box;
  static const String _indexKey = "notes_index";
  static const String _guestBannerDismissedKey =
      "guest_banner_dismissed";
  Box get box => _box;
  bool get isGuestBannerDismissed =>
      _box.get(
            _guestBannerDismissedKey,
            defaultValue: false,
          )
          as bool;

  Future<void> setGuestBannerDismissed(
    bool dismissed,
  ) async {
    await _box.put(_guestBannerDismissedKey, dismissed);
  }

  bool get hasLocalNotes => _getIndex().isNotEmpty;
  Future<void> initialize() async {
    _box = await Hive.openBox("notebox");
  }

  Future<void> _addToIndex(String noteId) async {
    final index = _getIndex();

    if (index.contains(noteId)) {
      return;
    }
    final updatedIndex = [...index, noteId];
    await _box.put(_indexKey, updatedIndex);
  }

  Future<void> _removeFromIndex(String noteId) async {
    final index = _getIndex();
    index.remove(noteId);
    await _box.put(_indexKey, index);
  }

  List<String> _getIndex() {
    final data = _box.get(_indexKey);
    if (data == null) return <String>[];
    if (data is List) return List<String>.from(data);
    return <String>[];
  }

  Future<void> saveNote(Note note) async {
    await _box.put(note.id, note);
    await _addToIndex(note.id);
  }

  Future<Note?> getNote(String noteId) async {
    return _box.get(noteId) as Note?;
  }

  Future<void> deleteNote(String noteId) async {
    await _removeFromIndex(noteId);
    await _box.delete(noteId);
  }

  Future<List<Note>> loadAllNotes() async {
    final noteIdList = _getIndex();
    final notes = <Note>[];

    for (String noteId in noteIdList) {
      final note = _box.get(noteId) as Note?;
      if (note != null) {
        notes.add(note);
      }
    }
    return notes;
  }

  Future<void> clearAllNotes() async {
    final bannerDismissed = isGuestBannerDismissed;
    await _box.clear();
    await setGuestBannerDismissed(bannerDismissed);
  }
}
