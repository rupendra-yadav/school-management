import 'package:flutter/material.dart';
import '../model/student_model.dart';
import '../repository/student_repository.dart';

class StudentController extends ChangeNotifier {
  final StudentRepository _repository;

  StudentController(this._repository);

  // ── State ─────────────────────────────────────────────────────────────────
  List<StudentModel> students = [];
  List<StudentModel> _allStudents = [];
  bool isLoading = false;
  String? errorMessage;
  String searchQuery = '';

  // ── Load all ──────────────────────────────────────────────────────────────
  Future<void> loadStudents() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      _allStudents = await _repository.getStudents();
      _applyFilter();
    } catch (e) {
      errorMessage = 'Failed to load students: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ── Search ────────────────────────────────────────────────────────────────
  void search(String query) {
    searchQuery = query.trim();
    if (searchQuery.isEmpty) {
      students = List.from(_allStudents);
    } else {
      final lower = searchQuery.toLowerCase();
      students = _allStudents
          .where((s) =>
              s.name.toLowerCase().contains(lower) ||
              s.className.toLowerCase().contains(lower) ||
              s.rollNumber.toLowerCase().contains(lower))
          .toList();
    }
    notifyListeners();
  }

  void _applyFilter() {
    if (searchQuery.isEmpty) {
      students = List.from(_allStudents);
    } else {
      search(searchQuery);
    }
  }

  // ── Add ───────────────────────────────────────────────────────────────────
  Future<bool> addStudent({
    required String name,
    required String className,
    required String rollNumber,
    String guardianName = '',
    String phone = '',
  }) async {
    try {
      await _repository.addStudent(StudentModel(
        name: name.trim(),
        className: className.trim(),
        rollNumber: rollNumber.trim(),
        guardianName: guardianName.trim(),
        phone: phone.trim(),
      ));
      await loadStudents();
      return true;
    } catch (e) {
      errorMessage = 'Failed to add student: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Update ────────────────────────────────────────────────────────────────
  Future<bool> updateStudent(StudentModel student) async {
    try {
      await _repository.updateStudent(student.copyWith(
        name: student.name.trim(),
        className: student.className.trim(),
        rollNumber: student.rollNumber.trim(),
      ));
      await loadStudents();
      return true;
    } catch (e) {
      errorMessage = 'Failed to update student: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Delete ────────────────────────────────────────────────────────────────
  Future<bool> deleteStudent(int id) async {
    try {
      await _repository.deleteStudent(id);
      await loadStudents();
      return true;
    } catch (e) {
      errorMessage = 'Failed to delete student: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Count ─────────────────────────────────────────────────────────────────
  Future<int> getCount() => _repository.getStudentCount();
}
