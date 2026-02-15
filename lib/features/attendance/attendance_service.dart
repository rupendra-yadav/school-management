import 'package:flutter/foundation.dart';
import '../../core/models.dart';

class AttendanceService extends ChangeNotifier {
  List<SchoolClass> _classes = [];
  List<SchoolClass> get classes => _classes;

  List<Section> _sections = [];
  List<Section> get sections => _sections;

  // Mock data - fetch classes for the logged-in user (Teacher)
  Future<void> fetchClasses(int schoolId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Generate mock classes
    _classes = [
      SchoolClass(id: 1, name: 'Class 1'),
      SchoolClass(id: 2, name: 'Class 2'),
      SchoolClass(id: 3, name: 'Class 3'),
      SchoolClass(id: 4, name: 'Class 4'),
      SchoolClass(id: 5, name: 'Class 5'),
      SchoolClass(id: 6, name: 'Class 6'),
      SchoolClass(id: 7, name: 'Class 7'),
      SchoolClass(id: 8, name: 'Class 8'),
      SchoolClass(id: 9, name: 'Class 9'),
      SchoolClass(id: 10, name: 'Class 10'),
    ];
    notifyListeners();
  }

  Future<void> fetchSections(int classId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    
    // Generate mock sections
    _sections = [
      Section(id: 1, name: 'Section A', classId: classId),
      Section(id: 2, name: 'Section B', classId: classId),
      Section(id: 3, name: 'Section C', classId: classId),
    ];
    notifyListeners();
  }

  Future<void> submitAttendance({
    required int classId,
    required int sectionId,
    required String date,
    required List<AttendanceRecord> records,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Mock submission - just print for demo
    print('Attendance submitted for Class $classId, Section $sectionId on $date');
    print('Records: ${records.length} students');
    
    // In a real app, this would save to local storage or sync with backend
  }
}
