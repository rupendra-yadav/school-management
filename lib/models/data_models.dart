// ── Fee Model ─────────────────────────────────────────────────────────────────
enum FeeStatus { paid, partial, unpaid }

class FeeRecord {
  final int id;
  final String studentName;
  final String className;
  final double totalAmount;
  final double paidAmount;
  final FeeStatus status;
  final String? paidDate;
  final String month;

  const FeeRecord({
    required this.id,
    required this.studentName,
    required this.className,
    required this.totalAmount,
    required this.paidAmount,
    required this.status,
    this.paidDate,
    required this.month,
  });

  double get balance => totalAmount - paidAmount;
}

// ── Expense Model ─────────────────────────────────────────────────────────────
class ExpenseRecord {
  final int id;
  final String category;
  final String description;
  final double amount;
  final String date;
  final bool approved;

  const ExpenseRecord({
    required this.id,
    required this.category,
    required this.description,
    required this.amount,
    required this.date,
    required this.approved,
  });
}

// ── Salary Model ──────────────────────────────────────────────────────────────
enum SalaryStatus { paid, pending, onHold }

class SalaryRecord {
  final int id;
  final String staffName;
  final String role;
  final double amount;
  final SalaryStatus status;
  final String month;

  const SalaryRecord({
    required this.id,
    required this.staffName,
    required this.role,
    required this.amount,
    required this.status,
    required this.month,
  });
}

// ── Attendance Model ──────────────────────────────────────────────────────────
enum AttendanceStatus { present, absent, late }

class AttendanceRecord {
  final int id;
  final String name;
  final String classOrRole;
  final AttendanceStatus status;
  final String date;

  const AttendanceRecord({
    required this.id,
    required this.name,
    required this.classOrRole,
    required this.status,
    required this.date,
  });
}

// ── Announcement Model ────────────────────────────────────────────────────────
class Announcement {
  final int id;
  final String title;
  final String body;
  final String postedBy;
  final String date;
  final String audience;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.postedBy,
    required this.date,
    required this.audience,
  });
}

// ── Note Model ────────────────────────────────────────────────────────────────
class NoteRecord {
  final int id;
  final String title;
  final String content;
  final String date;
  final String color;

  const NoteRecord({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.color,
  });
}

// ── MOCK DATA ─────────────────────────────────────────────────────────────────
class MockData {
  static const List<FeeRecord> fees = [
    FeeRecord(id: 1, studentName: 'Ahmed Khan', className: '10-A', totalAmount: 5000, paidAmount: 5000, status: FeeStatus.paid, paidDate: 'Jan 10, 2025', month: 'January'),
    FeeRecord(id: 2, studentName: 'Sara Ali', className: '9-B', totalAmount: 5000, paidAmount: 2500, status: FeeStatus.partial, paidDate: 'Jan 08, 2025', month: 'January'),
    FeeRecord(id: 3, studentName: 'Bilal Hassan', className: '8-C', totalAmount: 4500, paidAmount: 0, status: FeeStatus.unpaid, month: 'January'),
    FeeRecord(id: 4, studentName: 'Fatima Malik', className: '11-A', totalAmount: 6000, paidAmount: 6000, status: FeeStatus.paid, paidDate: 'Jan 12, 2025', month: 'January'),
    FeeRecord(id: 5, studentName: 'Omar Sheikh', className: '7-D', totalAmount: 4000, paidAmount: 1000, status: FeeStatus.partial, paidDate: 'Jan 05, 2025', month: 'January'),
    FeeRecord(id: 6, studentName: 'Zainab Qureshi', className: '10-B', totalAmount: 5000, paidAmount: 5000, status: FeeStatus.paid, paidDate: 'Jan 02, 2025', month: 'January'),
    FeeRecord(id: 7, studentName: 'Hassan Nawaz', className: '9-A', totalAmount: 4500, paidAmount: 0, status: FeeStatus.unpaid, month: 'January'),
  ];

  static const List<ExpenseRecord> expenses = [
    ExpenseRecord(id: 1, category: 'Utilities', description: 'Electricity Bill – January', amount: 12000, date: 'Jan 15, 2025', approved: true),
    ExpenseRecord(id: 2, category: 'Supplies', description: 'Stationery & Art Supplies', amount: 4500, date: 'Jan 12, 2025', approved: true),
    ExpenseRecord(id: 3, category: 'Maintenance', description: 'AC Repair – Computer Lab', amount: 8000, date: 'Jan 10, 2025', approved: false),
    ExpenseRecord(id: 4, category: 'Transport', description: 'Bus Fuel – January', amount: 15000, date: 'Jan 01, 2025', approved: true),
    ExpenseRecord(id: 5, category: 'Events', description: 'Annual Day Decoration', amount: 22000, date: 'Jan 20, 2025', approved: false),
  ];

  static const List<SalaryRecord> salaries = [
    SalaryRecord(id: 1, staffName: 'Mr. Usman Raza', role: 'Teacher', amount: 45000, status: SalaryStatus.paid, month: 'January'),
    SalaryRecord(id: 2, staffName: 'Ms. Nadia Baig', role: 'Teacher', amount: 42000, status: SalaryStatus.paid, month: 'January'),
    SalaryRecord(id: 3, staffName: 'Mr. Tariq Aziz', role: 'Staff', amount: 28000, status: SalaryStatus.pending, month: 'January'),
    SalaryRecord(id: 4, staffName: 'Ms. Hina Javed', role: 'Accountant', amount: 38000, status: SalaryStatus.paid, month: 'January'),
    SalaryRecord(id: 5, staffName: 'Mr. Kashif Iqbal', role: 'Staff', amount: 25000, status: SalaryStatus.onHold, month: 'January'),
    SalaryRecord(id: 6, staffName: 'Ms. Sana Pervaiz', role: 'Teacher', amount: 40000, status: SalaryStatus.pending, month: 'January'),
  ];

  static const List<AttendanceRecord> studentAttendance = [
    AttendanceRecord(id: 1, name: 'Ahmed Khan', classOrRole: '10-A', status: AttendanceStatus.present, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 2, name: 'Sara Ali', classOrRole: '9-B', status: AttendanceStatus.absent, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 3, name: 'Bilal Hassan', classOrRole: '8-C', status: AttendanceStatus.late, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 4, name: 'Fatima Malik', classOrRole: '11-A', status: AttendanceStatus.present, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 5, name: 'Omar Sheikh', classOrRole: '7-D', status: AttendanceStatus.present, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 6, name: 'Zainab Qureshi', classOrRole: '10-B', status: AttendanceStatus.absent, date: 'Jan 22, 2025'),
  ];

  static const List<AttendanceRecord> teacherAttendance = [
    AttendanceRecord(id: 1, name: 'Mr. Usman Raza', classOrRole: 'Teacher', status: AttendanceStatus.present, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 2, name: 'Ms. Nadia Baig', classOrRole: 'Teacher', status: AttendanceStatus.present, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 3, name: 'Mr. Tariq Aziz', classOrRole: 'Staff', status: AttendanceStatus.absent, date: 'Jan 22, 2025'),
    AttendanceRecord(id: 4, name: 'Ms. Hina Javed', classOrRole: 'Accountant', status: AttendanceStatus.late, date: 'Jan 22, 2025'),
  ];

  static const List<Announcement> announcements = [
    Announcement(id: 1, title: 'Annual Day 2025 – Save the Date!', body: 'We are pleased to announce that Annual Day will be held on February 28, 2025. All parents and students are cordially invited.', postedBy: 'Principal', date: 'Jan 20, 2025', audience: 'All'),
    Announcement(id: 2, title: 'Examination Schedule Released', body: 'Mid-term examinations will commence from February 10. Please collect detailed schedule from your class teacher.', postedBy: 'Admin', date: 'Jan 18, 2025', audience: 'Students'),
    Announcement(id: 3, title: 'Staff Meeting – Monday 9 AM', body: 'Mandatory staff meeting this Monday at 9:00 AM in the conference room. Please ensure attendance.', postedBy: 'Principal', date: 'Jan 17, 2025', audience: 'Staff'),
    Announcement(id: 4, title: 'Fee Deadline Reminder', body: 'January fees are due by Jan 25, 2025. Late payment will incur a fine of Rs. 500.', postedBy: 'Accountant', date: 'Jan 15, 2025', audience: 'Parents'),
  ];

  static const List<NoteRecord> notes = [
    NoteRecord(id: 1, title: 'Class 10-A Weak Students', content: 'Ahmed and Bilal need extra attention in Mathematics. Schedule remedial class for Friday.', date: 'Jan 21, 2025', color: '#E3F2FD'),
    NoteRecord(id: 2, title: 'Parent Meeting Agenda', content: 'Discuss quarterly results, discipline concerns, and upcoming exam schedule with parents.', date: 'Jan 19, 2025', color: '#FFF3E0'),
    NoteRecord(id: 3, title: 'Lab Equipment Needed', content: 'Request 5 new microscopes for Biology lab. Submit requisition to admin this week.', date: 'Jan 17, 2025', color: '#E8F5E9'),
  ];
}
