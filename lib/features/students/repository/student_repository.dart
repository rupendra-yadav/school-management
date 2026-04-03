import '../local/student_local_source.dart';
import '../model/student_model.dart';

class StudentRepository {
  final StudentLocalSource _localSource;

  StudentRepository(this._localSource);

  Future<List<StudentModel>> getStudents() =>
      _localSource.getStudents();

  Future<List<StudentModel>> searchStudents(String query) =>
      _localSource.searchStudents(query);

  Future<StudentModel?> getStudentById(int id) =>
      _localSource.getStudentById(id);

  Future<int> addStudent(StudentModel student) =>
      _localSource.insertStudent(student);

  Future<void> updateStudent(StudentModel student) =>
      _localSource.updateStudent(student);

  Future<void> deleteStudent(int id) =>
      _localSource.deleteStudent(id);

  Future<int> getStudentCount() =>
      _localSource.getStudentCount();
}
