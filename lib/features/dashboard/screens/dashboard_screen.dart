import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/user_model.dart';
import '../../../models/data_models.dart';
import '../../../routes/app_router.dart';

class DashboardScreen extends StatefulWidget {
  final AppUser user;
  const DashboardScreen({super.key, required this.user});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  // Module → (icon, color, bgColor, subtitle)
  static const Map<String, _ModuleInfo> _moduleInfo = {
    'Fees': _ModuleInfo(
      icon: Icons.credit_card_rounded,
      color: AppColors.feesAccent,
      bg: AppColors.feesBg,
      subtitle: 'Fee records & payments',
    ),
    'Expenses': _ModuleInfo(
      icon: Icons.receipt_long_rounded,
      color: AppColors.expenseAccent,
      bg: AppColors.expenseBg,
      subtitle: 'Track & add expenses',
    ),
    'Salary': _ModuleInfo(
      icon: Icons.account_balance_wallet_rounded,
      color: AppColors.salaryAccent,
      bg: AppColors.salaryBg,
      subtitle: 'Staff salary distribution',
    ),
    'Attendance': _ModuleInfo(
      icon: Icons.how_to_reg_rounded,
      color: AppColors.attendanceAccent,
      bg: AppColors.attendanceBg,
      subtitle: 'Mark & view attendance',
    ),
    'Engagement': _ModuleInfo(
      icon: Icons.campaign_rounded,
      color: AppColors.engagementAccent,
      bg: AppColors.engagementBg,
      subtitle: 'Announcements & events',
    ),
    'Notes': _ModuleInfo(
      icon: Icons.sticky_note_2_rounded,
      color: AppColors.notesAccent,
      bg: AppColors.notesBg,
      subtitle: 'Personal notes',
    ),
    'Reports': _ModuleInfo(
      icon: Icons.bar_chart_rounded,
      color: AppColors.reportsAccent,
      bg: AppColors.reportsBg,
      subtitle: 'Analytics & summaries',
    ),
  };

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  Widget _buildHeader() {
    final role = widget.user.role;
    return InkWell(
      onTap: () => AppRouter.navigateToModule(context, 'Profile', widget.user),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _greeting(),
                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.8),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.user.name,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${role.icon}  ${role.label}',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.user.school,
                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.7),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  role.icon,
                  style: const TextStyle(fontSize: 26),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    final modules = widget.user.role.allowedModules;
    final widgets = <Widget>[];

    if (modules.contains('Fees')) {
      final paid =
          MockData.fees.where((f) => f.status == FeeStatus.paid).length;
      final unpaid =
          MockData.fees.where((f) => f.status == FeeStatus.unpaid).length;
      widgets.addAll([
        StatsCard(
          title: 'Fees Collected',
          value: '$paid/${MockData.fees.length}',
          icon: Icons.check_circle_outline_rounded,
          color: AppColors.success,
          bgColor: AppColors.successBg,
          subtitle: 'This month',
        ),
        StatsCard(
          title: 'Fee Pending',
          value: '$unpaid',
          icon: Icons.pending_outlined,
          color: AppColors.error,
          bgColor: AppColors.errorBg,
          subtitle: 'Students',
        ),
      ]);
    }
    if (modules.contains('Attendance')) {
      final present = MockData.studentAttendance
          .where((a) => a.status == AttendanceStatus.present)
          .length;
      widgets.add(
        StatsCard(
          title: 'Present Today',
          value: '$present/${MockData.studentAttendance.length}',
          icon: Icons.people_outline_rounded,
          color: AppColors.primary,
          bgColor: AppColors.primarySoft,
          subtitle: 'Students',
        ),
      );
    }
    if (modules.contains('Salary')) {
      final pending = MockData.salaries
          .where((s) => s.status == SalaryStatus.pending)
          .length;
      widgets.add(
        StatsCard(
          title: 'Salary Pending',
          value: '$pending',
          icon: Icons.wallet_outlined,
          color: AppColors.warning,
          bgColor: AppColors.warningBg,
          subtitle: 'Staff members',
        ),
      );
    }

    if (widgets.isEmpty) return const SizedBox.shrink();

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.4,
      children: widgets,
    );
  }

  @override
  Widget build(BuildContext context) {
    final allowedModules = widget.user.role.allowedModules;

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.notifications_none_rounded,
                  size: 22, color: AppColors.textDark),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              // Quick stats
              if (allowedModules.length > 1) ...[
                const SectionHeader(title: 'Overview'),
                const SizedBox(height: 14),
                _buildQuickStats(),
                const SizedBox(height: 24),
              ],
              // Modules grid
              SectionHeader(
                title: 'My Modules',
                actionLabel: '${allowedModules.length} available',
              ),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.01,
                children: allowedModules.map((module) {
                  final info = _moduleInfo[module]!;
                  return ModuleCard(
                    title: module,
                    subtitle: info.subtitle,
                    icon: info.icon,
                    iconColor: info.color,
                    iconBg: info.bg,
                    onTap: () => AppRouter.navigateToModule(
                        context, module, widget.user),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleInfo {
  final IconData icon;
  final Color color;
  final Color bg;
  final String subtitle;

  const _ModuleInfo({
    required this.icon,
    required this.color,
    required this.bg,
    required this.subtitle,
  });
}
