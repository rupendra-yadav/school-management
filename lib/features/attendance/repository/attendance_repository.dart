import '../local/attendance_local_source.dart';
import '../model/attendance_model.dart';

class AttendanceRepository {
  final AttendanceLocalSource _localSource;

  AttendanceRepository(this._localSource);

  Future<List<AttendanceModel>> getForDate(DateTime date) =>
      _localSource.getAttendanceForDate(date);

  Future<void> saveAll(List<AttendanceModel> records) =>
      _localSource.saveAllForDate(records);

  Future<Map<AttendanceStatusType, int>> getSummary(DateTime date) =>
      _localSource.getSummaryForDate(date);
}
