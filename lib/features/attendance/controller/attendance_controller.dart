import 'package:flutter/material.dart';
import '../model/attendance_model.dart';
import '../repository/attendance_repository.dart';

class AttendanceController extends ChangeNotifier {
  final AttendanceRepository _repository;

  AttendanceController(this._repository);

  // ── State ─────────────────────────────────────────────────────────────────
  List<AttendanceModel> records = [];
  DateTime selectedDate = DateTime.now();
  bool isLoading = false;
  bool isSaving = false;
  String? errorMessage;
  bool savedSuccessfully = false;

  int get presentCount =>
      records.where((r) => r.status == AttendanceStatusType.present).length;
  int get absentCount =>
      records.where((r) => r.status == AttendanceStatusType.absent).length;
  int get lateCount =>
      records.where((r) => r.status == AttendanceStatusType.late).length;

  // ── Load ──────────────────────────────────────────────────────────────────
  Future<void> loadForDate(DateTime date) async {
    selectedDate = date;
    isLoading = true;
    savedSuccessfully = false;
    errorMessage = null;
    notifyListeners();

    try {
      records = await _repository.getForDate(date);
    } catch (e) {
      errorMessage = 'Failed to load attendance: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ── Update single record status in memory ─────────────────────────────────
  void updateStatus(int studentId, AttendanceStatusType status) {
    final index = records.indexWhere((r) => r.studentId == studentId);
    if (index != -1) {
      records[index] = records[index].copyWith(status: status);
      notifyListeners();
    }
  }

  // ── Save all to DB ────────────────────────────────────────────────────────
  Future<bool> saveAll() async {
    isSaving = true;
    savedSuccessfully = false;
    errorMessage = null;
    notifyListeners();

    try {
      await _repository.saveAll(records);
      savedSuccessfully = true;
      return true;
    } catch (e) {
      errorMessage = 'Failed to save attendance: $e';
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }
}
