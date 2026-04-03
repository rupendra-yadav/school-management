import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/data_models.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  // Number formatter: 1000 → 1k, 100000 → 1L, 1500 → 1.5k, etc.
  String _formatNumber(num value) {
    if (value >= 100000) {
      final l = value / 100000;
      return '${l % 1 == 0 ? l.toInt() : l.toStringAsFixed(1)}L';
    } else if (value >= 1000) {
      final k = value / 1000;
      return '${k % 1 == 0 ? k.toInt() : k.toStringAsFixed(1)}k';
    }
    return value.toInt().toString();
  }

  @override
  Widget build(BuildContext context) {
    final totalFees = MockData.fees.fold(0.0, (s, f) => s + f.totalAmount);
    final collectedFees = MockData.fees.fold(0.0, (s, f) => s + f.paidAmount);
    final totalExpenses = MockData.expenses.fold(0.0, (s, e) => s + e.amount);
    final totalSalary = MockData.salaries.fold(0.0, (s, sal) => s + sal.amount);
    final presentStudents = MockData.studentAttendance
        .where((a) => a.status == AttendanceStatus.present)
        .length;

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(title: const Text('Reports')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview grid
            const SectionHeader(title: 'January 2025 Overview'),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              children: [
                StatsCard(
                  title: 'Fees Collected',
                  value: 'Rs ${_formatNumber(collectedFees)}',
                  icon: Icons.credit_card_rounded,
                  color: AppColors.feesAccent,
                  bgColor: AppColors.feesBg,
                  subtitle: 'of Rs ${_formatNumber(totalFees)} total',
                ),
                StatsCard(
                  title: 'Total Expenses',
                  value: 'Rs ${_formatNumber(totalExpenses)}',
                  icon: Icons.receipt_long_rounded,
                  color: AppColors.expenseAccent,
                  bgColor: AppColors.expenseBg,
                  subtitle: '${MockData.expenses.length} transactions',
                ),
                StatsCard(
                  title: 'Salary Disbursed',
                  value: 'Rs ${_formatNumber(
                    MockData.salaries
                        .where((s) => s.status == SalaryStatus.paid)
                        .fold(0.0, (sum, sal) => sum + sal.amount),
                  )}',
                  icon: Icons.wallet_rounded,
                  color: AppColors.salaryAccent,
                  bgColor: AppColors.salaryBg,
                  subtitle: 'of Rs ${_formatNumber(totalSalary)} total',
                ),
                StatsCard(
                  title: 'Today\'s Attendance',
                  value:
                      '$presentStudents/${MockData.studentAttendance.length}',
                  icon: Icons.people_outline_rounded,
                  color: AppColors.attendanceAccent,
                  bgColor: AppColors.attendanceBg,
                  subtitle: 'Students present',
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Financial Summary
            const SectionHeader(title: 'Financial Summary'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.grey200),
              ),
              child: Column(
                children: [
                  InfoRow(
                    label: 'Total Fee Income',
                    value: 'Rs ${collectedFees.toInt()}',
                    valueColor: AppColors.success,
                  ),
                  const Divider(),
                  InfoRow(
                    label: 'Total Expenses',
                    value: '- Rs ${totalExpenses.toInt()}',
                    valueColor: AppColors.error,
                  ),
                  const Divider(),
                  InfoRow(
                    label: 'Salary Disbursed',
                    value:
                        '- Rs ${MockData.salaries.where((s) => s.status == SalaryStatus.paid).fold(0.0, (s, sal) => s + sal.amount).toInt()}',
                    valueColor: AppColors.error,
                  ),
                  const Divider(),
                  InfoRow(
                    label: 'Net Balance',
                    value:
                        'Rs ${(collectedFees - totalExpenses - MockData.salaries.where((s) => s.status == SalaryStatus.paid).fold(0.0, (s, sal) => s + sal.amount)).toInt()}',
                    valueColor: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Attendance breakdown
            const SectionHeader(title: 'Attendance Summary'),
            const SizedBox(height: 12),
            _buildAttBar('Present', AttendanceStatus.present,
                MockData.studentAttendance, AppColors.success),
            const SizedBox(height: 8),
            _buildAttBar('Absent', AttendanceStatus.absent,
                MockData.studentAttendance, AppColors.error),
            const SizedBox(height: 8),
            _buildAttBar('Late', AttendanceStatus.late,
                MockData.studentAttendance, AppColors.warning),
          ],
        ),
      ),
    );
  }

  Widget _buildAttBar(String label, AttendanceStatus status,
      List<AttendanceRecord> records, Color color) {
    final count = records.where((r) => r.status == status).length;
    final pct = count / records.length;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600, color: color)),
              Text('$count students',
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textLight)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              backgroundColor: AppColors.grey200,
              color: color,
              minHeight: 7,
            ),
          ),
        ],
      ),
    );
  }
}
