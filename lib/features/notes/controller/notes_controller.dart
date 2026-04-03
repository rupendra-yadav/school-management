import 'package:flutter/material.dart';
import '../model/note_model.dart';
import '../repository/notes_repository.dart';

class NotesController extends ChangeNotifier {
  final NotesRepository _repository;

  NotesController(this._repository);

  // ── State ─────────────────────────────────────────────────────────────────
  List<NoteModel> notes = [];
  bool isLoading = false;
  String? errorMessage;

  // ── Load ──────────────────────────────────────────────────────────────────
  Future<void> loadNotes() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      notes = await _repository.getNotes();
    } catch (e) {
      errorMessage = 'Failed to load notes: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ── Add ───────────────────────────────────────────────────────────────────
  Future<bool> addNote({
    required String title,
    required String content,
    required String color,
  }) async {
    try {
      await _repository.addNote(NoteModel(
        title: title.trim(),
        content: content.trim(),
        color: color,
      ));
      await loadNotes();
      return true;
    } catch (e) {
      errorMessage = 'Failed to add note: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Update ────────────────────────────────────────────────────────────────
  Future<bool> updateNote(NoteModel note) async {
    try {
      await _repository.updateNote(note);
      await loadNotes();
      return true;
    } catch (e) {
      errorMessage = 'Failed to update note: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Delete ────────────────────────────────────────────────────────────────
  Future<bool> deleteNote(int id) async {
    try {
      await _repository.deleteNote(id);
      await loadNotes();
      return true;
    } catch (e) {
      errorMessage = 'Failed to delete note: $e';
      notifyListeners();
      return false;
    }
  }
}
