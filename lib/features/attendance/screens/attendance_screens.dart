import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/data_models.dart';
import '../../../models/user_model.dart';

class AttendanceScreen extends StatefulWidget {
  final UserRole role;
  const AttendanceScreen({super.key, required this.role});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  // Local attendance state for marking
  late List<AttendanceStatus?> _studentStatuses;
  late List<AttendanceStatus?> _teacherStatuses;

  @override
  void initState() {
    super.initState();
    final showBoth = widget.role == UserRole.admin || widget.role == UserRole.principal;
    _tabController = TabController(
      length: showBoth ? 2 : 1,
      vsync: this,
    );
    _studentStatuses =
        List.generate(MockData.studentAttendance.length, (i) => MockData.studentAttendance[i].status);
    _teacherStatuses =
        List.generate(MockData.teacherAttendance.length, (i) => MockData.teacherAttendance[i].status);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get _showBothTabs =>
      widget.role == UserRole.admin || widget.role == UserRole.principal;

  Widget _buildAttendanceList(
      List<AttendanceRecord> records, List<AttendanceStatus?> statuses, bool editable) {
    final present = statuses.where((s) => s == AttendanceStatus.present).length;
    final absent = statuses.where((s) => s == AttendanceStatus.absent).length;
    final late = statuses.where((s) => s == AttendanceStatus.late).length;

    return Column(
      children: [
        // Summary
        Container(
          color: AppColors.white,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _AttChip(label: 'Present', value: '$present', color: AppColors.success),
              const SizedBox(width: 8),
              _AttChip(label: 'Absent', value: '$absent', color: AppColors.error),
              const SizedBox(width: 8),
              _AttChip(label: 'Late', value: '$late', color: AppColors.warning),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: records.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final rec = records[i];
              final status = statuses[i];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.grey200),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.grey100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          rec.name.split(' ').first[0],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textMedium,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rec.name,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                          ),
                          Text(
                            rec.classOrRole,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (editable)
                      Row(
                        children: [
                          _AttBtn(
                            icon: Icons.check_rounded,
                            isSelected: status == AttendanceStatus.present,
                            color: AppColors.success,
                            onTap: () => setState(() => statuses[i] = AttendanceStatus.present),
                          ),
                          const SizedBox(width: 6),
                          _AttBtn(
                            icon: Icons.schedule_rounded,
                            isSelected: status == AttendanceStatus.late,
                            color: AppColors.warning,
                            onTap: () => setState(() => statuses[i] = AttendanceStatus.late),
                          ),
                          const SizedBox(width: 6),
                          _AttBtn(
                            icon: Icons.close_rounded,
                            isSelected: status == AttendanceStatus.absent,
                            color: AppColors.error,
                            onTap: () => setState(() => statuses[i] = AttendanceStatus.absent),
                          ),
                        ],
                      )
                    else
                      StatusBadge.forAttendanceStatus(status ?? AttendanceStatus.present),
                  ],
                ),
              );
            },
          ),
        ),
        if (editable)
          Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              label: 'Save Attendance',
              icon: Icons.save_rounded,
              backgroundColor: AppColors.attendanceAccent,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Attendance saved successfully!'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTeacher = widget.role == UserRole.teacher;
    final isStaff = widget.role == UserRole.staff;

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: const Text('Attendance'),
        bottom: _showBothTabs
            ? TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Students'),
                  Tab(text: 'Staff'),
                ],
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textLight,
                indicatorColor: AppColors.primary,
                dividerColor: AppColors.grey200,
              )
            : null,
      ),
      body: _showBothTabs
          ? TabBarView(
              controller: _tabController,
              children: [
                _buildAttendanceList(
                    MockData.studentAttendance, _studentStatuses, true),
                _buildAttendanceList(
                    MockData.teacherAttendance, _teacherStatuses, false),
              ],
            )
          : _buildAttendanceList(
              isTeacher || isStaff
                  ? MockData.studentAttendance
                  : MockData.teacherAttendance,
              isTeacher || isStaff ? _studentStatuses : _teacherStatuses,
              isTeacher,
            ),
    );
  }
}

class _AttChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _AttChip(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: color)),
            Text(label,
                style: const TextStyle(
                    fontSize: 11, color: AppColors.textLight)),
          ],
        ),
      ),
    );
  }
}

class _AttBtn extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _AttBtn({
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isSelected ? color : AppColors.grey100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: isSelected ? AppColors.white : AppColors.grey500,
        ),
      ),
    );
  }
}
