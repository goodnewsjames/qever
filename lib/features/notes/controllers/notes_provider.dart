import 'package:material_ui/material_ui.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:qever/core/utils/extensions/extensions.dart';
import 'package:qever/core/utils/constants/order_option.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/core/services/hive_service.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];
  final HiveService _hiveService;
  bool get isAnonymousUser => AuthService.isAnonymousUser;
  NotesProvider(this._hiveService)
    : isBannerDismissed =
          _hiveService.isGuestBannerDismissed;
  List<Note> get notes =>
      [..._notes.where(_test)]..sort(_compare);
  List<Note> get favoriteNotes =>
      [..._favoriteNotes.where(_test)]..sort(_compare);

  List<Note> get _favoriteNotes => [
    ..._notes.where((note) => note.isFavorite),
  ];

  Future<void> toggleFavorite(Note note) async {
    final index = _notes.indexWhere(
      (element) => element.id == note.id,
    );

    if (index == -1) return;

    final updatedNote = note.copyWith(
      isFavorite: !note.isFavorite,
      needsSync: !isAnonymousUser,
    );

    await _hiveService.saveNote(updatedNote);

    _notes[index] = updatedNote;
    notifyListeners();
  }

  bool _test(Note note) {
    final term = _searchTerm.toLowerCase().trim();
    final title = note.title?.toLowerCase() ?? "";
    final content = note.content?.toLowerCase() ?? "";
    final tags =
        note.tags?.map((e) => e.toLowerCase()).toList() ??
        [];

    return title.contains(term) ||
        content.contains(term) ||
        // tags.any((element) => element.contains(term));
        tags.deepContains(term);
  }

  int _compare(Note note1, Note note2) {
    if (_orderBy == OrderOption.dateModified) {
      return _isDecending
          ? note2.dateModified.compareTo(note1.dateModified)
          : note1.dateModified.compareTo(
              note2.dateModified,
            );
    } else {
      return _isDecending
          ? note2.dateCreated.compareTo(note1.dateCreated)
          : note1.dateCreated.compareTo(note2.dateCreated);
    }
  }

  Future<void> loadAllNotes() async {
    final List<Note> notes = await _hiveService
        .loadAllNotes();
    _notes.clear();
    _notes.addAll(notes.where((n) => !n.isDeleted));
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    final newNote = note.copyWith(
      needsSync: !isAnonymousUser,
    );
    await _hiveService.saveNote(newNote);
    _notes.add(newNote);
    notifyListeners();
  }

  Future<void> markAllNotesForSync() async {
    final localNotes = await _hiveService.loadAllNotes();
    for (final note in localNotes) {
      final updatedNote = note.copyWith(needsSync: true);

      await _hiveService.saveNote(updatedNote);
    }

    await loadAllNotes();
  }

  Future<void> updateNote(Note note) async {
    final index = _notes.indexWhere(
      (element) => element.id == note.id,
    );

    if (index == -1) return;

    final updatedNote = note.copyWith(
      dateModified: DateTime.now(),
      needsSync: !isAnonymousUser,
    );

    await _hiveService.saveNote(updatedNote);

    _notes[index] = updatedNote;
    notifyListeners();
  }

  Future<void> deleteNote(Note note) async {
    if (isAnonymousUser) {
      await _hiveService.deleteNote(note.id);
    } else {
      final updatedNote = note.copyWith(
        isDeleted: true,
        needsSync: true,
        dateModified: DateTime.now(),
      );

      await _hiveService.saveNote(updatedNote);
    }

    _notes.removeWhere((n) => n.id == note.id);

    notifyListeners();
  }

  Future<void> clearAllNotes() async {
    _notes.clear();
    await _hiveService.clearAllNotes();
    notifyListeners();
  }

  OrderOption _orderBy = OrderOption.dateModified;
  set orderBy(OrderOption value) {
    _orderBy = value;
    notifyListeners();
  }

  OrderOption get orderBy => _orderBy;
  bool _isDecending = true;

  set isDecending(bool value) {
    _isDecending = value;
    notifyListeners();
  }

  bool isBannerDismissed;

  Future<void> toogleIsBannerDismissed() async {
    isBannerDismissed = !isBannerDismissed;
    notifyListeners();
    await _hiveService.setGuestBannerDismissed(
      isBannerDismissed,
    );
  }

  bool get isDecending => _isDecending;

  bool _isGrid = true;

  set isGrid(bool value) {
    _isGrid = value;
    notifyListeners();
  }

  bool get isGrid => _isGrid;

  String _searchTerm = "";
  set searchTerm(String value) {
    _searchTerm = value;
    notifyListeners();
  }

  String get searchTerm => _searchTerm;
}
