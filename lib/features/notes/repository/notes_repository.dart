import '../local/notes_local_source.dart';
import '../model/note_model.dart';

class NotesRepository {
  final NotesLocalSource _localSource;

  NotesRepository(this._localSource);

  Future<List<NoteModel>> getNotes() => _localSource.getNotes();

  Future<int> addNote(NoteModel note) => _localSource.insertNote(note);

  Future<void> updateNote(NoteModel note) => _localSource.updateNote(note);

  Future<void> deleteNote(int id) => _localSource.deleteNote(id);
}
