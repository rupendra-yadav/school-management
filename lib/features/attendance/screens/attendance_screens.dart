import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/user_model.dart';
import '../controller/attendance_controller.dart';
import '../model/attendance_model.dart';

class AttendanceScreen extends StatefulWidget {
  final UserRole role;
  const AttendanceScreen({super.key, required this.role});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceController>().loadForDate(DateTime.now());
    });
  }

  bool get _canEdit =>
      widget.role == UserRole.admin ||
      widget.role == UserRole.teacher ||
      widget.role == UserRole.principal;

  Future<void> _pickDate(BuildContext context, AttendanceController ctrl) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: ctrl.selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      ctrl.loadForDate(picked);
    }
  }

  String _formatDate(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected = DateTime(d.year, d.month, d.day);
    if (selected == today) return 'Today';
    if (selected == today.subtract(const Duration(days: 1))) return 'Yesterday';
    return '${d.day}/${d.month}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      body: Consumer<AttendanceController>(
        builder: (context, ctrl, _) {
          return Column(
            children: [
              // ── Date selector bar ────────────────────────────────────────
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Row(
                  children: [
                    // Date pill
                    GestureDetector(
                      onTap: () => _pickDate(context, ctrl),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 9),
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.primaryMid),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                size: 15, color: AppColors.primary),
                            const SizedBox(width: 7),
                            Text(
                              _formatDate(ctrl.selectedDate),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_drop_down_rounded,
                                size: 18, color: AppColors.primary),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Summary chips
                    _MiniChip(
                        label: '${ctrl.presentCount} P',
                        color: AppColors.success),
                    const SizedBox(width: 6),
                    _MiniChip(
                        label: '${ctrl.absentCount} A',
                        color: AppColors.error),
                    const SizedBox(width: 6),
                    _MiniChip(
                        label: '${ctrl.lateCount} L',
                        color: AppColors.warning),
                  ],
                ),
              ),
              const Divider(height: 1),

              // ── Content ──────────────────────────────────────────────────
              Expanded(
                child: ctrl.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppColors.primary))
                    : ctrl.records.isEmpty
                        ? const EmptyState(
                            icon: Icons.people_outline_rounded,
                            title: 'No Students Found',
                            subtitle:
                                'Add students first to mark attendance.',
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: ctrl.records.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, i) {
                              final record = ctrl.records[i];
                              return _AttendanceTile(
                                record: record,
                                editable: _canEdit,
                                onStatusChanged: (status) {
                                  ctrl.updateStatus(
                                      record.studentId, status);
                                },
                              );
                            },
                          ),
              ),

              // ── Save button (only for editors) ───────────────────────────
              if (_canEdit && ctrl.records.isNotEmpty)
                Container(
                  color: AppColors.white,
                  padding: EdgeInsets.fromLTRB(
                    16,
                    12,
                    16,
                    12 + MediaQuery.of(context).padding.bottom,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: ctrl.isSaving
                          ? null
                          : () async {
                              final success = await ctrl.saveAll();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(success
                                        ? 'Attendance saved for ${_formatDate(ctrl.selectedDate)}'
                                        : 'Failed to save. Try again.'),
                                    backgroundColor: success
                                        ? AppColors.success
                                        : AppColors.error,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.attendanceAccent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: ctrl.isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save_rounded, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'Save Attendance',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ── Attendance tile ───────────────────────────────────────────────────────────
class _AttendanceTile extends StatelessWidget {
  final AttendanceModel record;
  final bool editable;
  final void Function(AttendanceStatusType) onStatusChanged;

  const _AttendanceTile({
    required this.record,
    required this.editable,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                record.studentName.isNotEmpty
                    ? record.studentName[0].toUpperCase()
                    : '?',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textMedium,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Name + class
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.studentName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'Class ${record.studentClass}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          // Status buttons or badge
          if (editable)
            Row(
              children: [
                _AttBtn(
                  icon: Icons.check_rounded,
                  isSelected: record.status == AttendanceStatusType.present,
                  color: AppColors.success,
                  onTap: () => onStatusChanged(AttendanceStatusType.present),
                ),
                const SizedBox(width: 6),
                _AttBtn(
                  icon: Icons.schedule_rounded,
                  isSelected: record.status == AttendanceStatusType.late,
                  color: AppColors.warning,
                  onTap: () => onStatusChanged(AttendanceStatusType.late),
                ),
                const SizedBox(width: 6),
                _AttBtn(
                  icon: Icons.close_rounded,
                  isSelected: record.status == AttendanceStatusType.absent,
                  color: AppColors.error,
                  onTap: () => onStatusChanged(AttendanceStatusType.absent),
                ),
              ],
            )
          else
            _statusBadge(record.status),
        ],
      ),
    );
  }

  Widget _statusBadge(AttendanceStatusType status) {
    Color color;
    Color bg;
    switch (status) {
      case AttendanceStatusType.present:
        color = AppColors.success;
        bg = AppColors.successBg;
        break;
      case AttendanceStatusType.absent:
        color = AppColors.error;
        bg = AppColors.errorBg;
        break;
      case AttendanceStatusType.late:
        color = AppColors.warning;
        bg = AppColors.warningBg;
        break;
    }
    return StatusBadge(
      label: status.label,
      color: color,
      backgroundColor: bg,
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isSelected ? color : AppColors.grey100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: isSelected ? Colors.white : AppColors.grey500,
        ),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  final String label;
  final Color color;

  const _MiniChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
