import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'attendance_service.dart';
import '../../core/models.dart';
import '../auth/auth_service.dart';

class MarkAttendancePage extends StatefulWidget {
  const MarkAttendancePage({super.key});

  @override
  State<MarkAttendancePage> createState() => _MarkAttendancePageState();
}

class _MarkAttendancePageState extends State<MarkAttendancePage> {
  SchoolClass? _selectedClass;
  Section? _selectedSection;
  final DateTime _selectedDate = DateTime.now();
  
  // Dummy students for now as we don't have a Student API yet.
  // In a real app, we'd fetch students for the section.
  final List<String> _dummyStudents = [
    'Alice Johnson', 'Bob Smith', 'Charlie Brown', 'David Lee', 'Eva Green'
  ];
  Map<String, String> _attendanceStatus = {};

  @override
  void initState() {
    super.initState();
    // Fetch classes on load
    WidgetsBinding.instance.addPostFrameCallback((_) {
       // We need school ID. For v1 demo we might hardcode or fetch user's school.
       // Assuming user has school_id in their profile.
       // For now, let's try fetching with a placeholder or if the user is linked.
       // Ideally AuthService should expose schoolId.
       _loadClasses();
    });
  }

  Future<void> _loadClasses() async {
      // In a real scenario, we'd get schoolId from AuthService
      // await Provider.of<AttendanceService>(context, listen: false).fetchClasses(1);
      
      // Since we implemented fetchClasses taking an ID, we need to know it.
      // Let's assume for this Demo, the backend filters by user's school if we don't pass it, 
      // or we just pass 1 for the first school created.
      await Provider.of<AttendanceService>(context, listen: false).fetchClasses(1);
  }

  void _onClassChanged(SchoolClass? newValue) {
    setState(() {
      _selectedClass = newValue;
      _selectedSection = null;
    });
    if (newValue != null) {
      Provider.of<AttendanceService>(context, listen: false).fetchSections(newValue.id);
    }
  }

  void _submit() async {
    if (_selectedClass == null || _selectedSection == null) return;

    List<AttendanceRecord> records = _dummyStudents.map((name) {
      return AttendanceRecord(
        studentName: name,
        status: _attendanceStatus[name] ?? 'PRESENT',
      );
    }).toList();

    try {
      await Provider.of<AttendanceService>(context, listen: false).submitAttendance(
        classId: _selectedClass!.id,
        sectionId: _selectedSection!.id,
        date: DateFormat('yyyy-MM-dd').format(_selectedDate),
        records: records,
      );
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Attendance Submitted!')));
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final attendanceService = Provider.of<AttendanceService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Mark Attendance')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<SchoolClass>(
              value: _selectedClass,
              hint: const Text('Select Class'),
              items: attendanceService.classes.map((c) {
                return DropdownMenuItem(value: c, child: Text(c.name));
              }).toList(),
              onChanged: _onClassChanged,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Section>(
              value: _selectedSection,
              hint: const Text('Select Section'),
              items: attendanceService.sections.map((s) {
                return DropdownMenuItem(value: s, child: Text(s.name));
              }).toList(),
              onChanged: (val) => setState(() => _selectedSection = val),
            ),
            const SizedBox(height: 16),
            Text('Date: ${DateFormat('yyyy-MM-dd').format(_selectedDate)}'),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _dummyStudents.length,
                itemBuilder: (context, index) {
                  final student = _dummyStudents[index];
                  final status = _attendanceStatus[student] ?? 'PRESENT';
                  return ListTile(
                    title: Text(student),
                    trailing: DropdownButton<String>(
                      value: status,
                      items: const [
                        DropdownMenuItem(value: 'PRESENT', child: Text('Present')),
                        DropdownMenuItem(value: 'ABSENT', child: Text('Absent')),
                      ],
                      onChanged: (val) {
                        setState(() {
                          _attendanceStatus[student] = val!;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(onPressed: _submit, child: const Text('Submit Attendance')),
          ],
        ),
      ),
    );
  }
}
