import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../model/note_model.dart';

class NotesLocalSource {
  final AppDatabase _db;

  NotesLocalSource(this._db);

  NoteModel _toModel(Note row) => NoteModel(
        id: row.id,
        title: row.title,
        content: row.content,
        color: row.color,
        createdAt: row.createdAt,
      );

  Future<List<NoteModel>> getNotes() async {
    final rows = await (_db.select(_db.notes)
          ..orderBy([(n) => OrderingTerm.desc(n.createdAt)]))
        .get();
    return rows.map(_toModel).toList();
  }

  Future<int> insertNote(NoteModel note) async {
    return _db.into(_db.notes).insert(
          NotesCompanion.insert(
            title: note.title,
            content: Value(note.content),
            color: Value(note.color),
          ),
        );
  }

  Future<void> updateNote(NoteModel note) async {
    await (_db.update(_db.notes)..where((n) => n.id.equals(note.id!)))
        .write(NotesCompanion(
      title: Value(note.title),
      content: Value(note.content),
      color: Value(note.color),
    ));
  }

  Future<void> deleteNote(int id) async {
    await (_db.delete(_db.notes)..where((n) => n.id.equals(id))).go();
  }
}
