import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../models/user_model.dart';
import '../../../models/data_models.dart';
import '../../../routes/app_router.dart';
import '../../students/controller/student_controller.dart';
import '../../attendance/controller/attendance_controller.dart';
import '../../notes/controller/notes_controller.dart';
import '../../auth/screens/login_screen.dart';

// ignore_for_file: prefer_const_constructors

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
  int _currentTab = 0;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();

    // Pre-load live counts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StudentController>().loadStudents();
      context.read<AttendanceController>().loadForDate(DateTime.now());
    });
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  static const Map<String, _ModuleInfo> _moduleInfo = {
    'Fees': _ModuleInfo(
        icon: Icons.credit_card_rounded,
        color: AppColors.feesAccent,
        bg: AppColors.feesBg,
        subtitle: 'Fee records & payments'),
    'Expenses': _ModuleInfo(
        icon: Icons.receipt_long_rounded,
        color: AppColors.expenseAccent,
        bg: AppColors.expenseBg,
        subtitle: 'Track & add expenses'),
    'Salary': _ModuleInfo(
        icon: Icons.account_balance_wallet_rounded,
        color: AppColors.salaryAccent,
        bg: AppColors.salaryBg,
        subtitle: 'Staff salary distribution'),
    'Attendance': _ModuleInfo(
        icon: Icons.how_to_reg_rounded,
        color: AppColors.attendanceAccent,
        bg: AppColors.attendanceBg,
        subtitle: 'Mark & view attendance'),
    'Engagement': _ModuleInfo(
        icon: Icons.campaign_rounded,
        color: AppColors.engagementAccent,
        bg: AppColors.engagementBg,
        subtitle: 'Announcements & events'),
    'Notes': _ModuleInfo(
        icon: Icons.sticky_note_2_rounded,
        color: AppColors.notesAccent,
        bg: AppColors.notesBg,
        subtitle: 'Personal notes'),
    'Reports': _ModuleInfo(
        icon: Icons.bar_chart_rounded,
        color: AppColors.reportsAccent,
        bg: AppColors.reportsBg,
        subtitle: 'Analytics & summaries'),
    'Students': _ModuleInfo(
        icon: Icons.people_rounded,
        color: AppColors.primary,
        bg: AppColors.primarySoft,
        subtitle: 'Manage student records'),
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

  // ── Live stats from controllers ──────────────────────────────────────────────
  Widget _buildQuickStats() {
    final modules = widget.user.role.allowedModules;
    final widgets = <Widget>[];

    if (modules.contains('Students') || modules.contains('Attendance')) {
      widgets.add(
        Consumer<StudentController>(
          builder: (_, ctrl, __) => StatsCard(
            title: 'Total Students',
            value: '${ctrl.students.length}',
            icon: Icons.people_rounded,
            color: AppColors.primary,
            bgColor: AppColors.primarySoft,
            subtitle: 'Registered',
          ),
        ),
      );
    }

    if (modules.contains('Attendance')) {
      widgets.add(
        Consumer<AttendanceController>(
          builder: (_, ctrl, __) => StatsCard(
            title: 'Present Today',
            value: ctrl.records.isEmpty
                ? '—'
                : '${ctrl.presentCount}/${ctrl.records.length}',
            icon: Icons.how_to_reg_rounded,
            color: AppColors.success,
            bgColor: AppColors.successBg,
            subtitle: 'Students',
          ),
        ),
      );
    }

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
          color: AppColors.feesAccent,
          bgColor: AppColors.feesBg,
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

    if (modules.contains('Salary')) {
      final pending = MockData.salaries
          .where((s) => s.status == SalaryStatus.pending)
          .length;
      widgets.add(StatsCard(
        title: 'Salary Pending',
        value: '$pending',
        icon: Icons.wallet_outlined,
        color: AppColors.warning,
        bgColor: AppColors.warningBg,
        subtitle: 'Staff members',
      ));
    }

    if (widgets.isEmpty) return const SizedBox.shrink();

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      children: widgets,
    );
  }

  // ── Dashboard tab ──────────────────────────────────────────────────────────
  Widget _buildDashboardTab() {
    final allowedModules = [
      ...widget.user.role.allowedModules,
      if (widget.user.role == UserRole.admin ||
          widget.user.role == UserRole.principal ||
          widget.user.role == UserRole.teacher)
        'Students',
    ];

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
              if (allowedModules.length > 1) ...[
                const SectionHeader(title: 'Overview'),
                const SizedBox(height: 14),
                _buildQuickStats(),
                const SizedBox(height: 24),
              ],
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
                childAspectRatio: 1.1,
                children: allowedModules.map((module) {
                  final info = _moduleInfo[module];
                  if (info == null) return const SizedBox.shrink();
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

  // ── Profile tab (inline, no separate route needed) ─────────────────────────
  Widget _buildProfileTab() {
    return _ProfileTabBody(user: widget.user);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      body: IndexedStack(
        index: _currentTab,
        children: [
          _buildDashboardTab(),
          _buildProfileTab(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.grey200)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _NavItem(
                  icon: Icons.grid_view_rounded,
                  label: 'Dashboard',
                  isSelected: _currentTab == 0,
                  onTap: () => setState(() => _currentTab = 0),
                ),
                _NavItem(
                  icon: Icons.person_outline_rounded,
                  label: 'Profile',
                  isSelected: _currentTab == 1,
                  onTap: () => setState(() => _currentTab = 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Bottom nav item ───────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 22,
                color: isSelected ? AppColors.primary : AppColors.grey500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                color: isSelected ? AppColors.primary : AppColors.grey500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Inline Profile tab ────────────────────────────────────────────────────────
class _ProfileTabBody extends StatelessWidget {
  final AppUser user;
  const _ProfileTabBody({required this.user});

  void _showLogoutSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _LogoutSheet(
        onConfirm: () {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profile'),
        backgroundColor: AppColors.grey50,
        scrolledUnderElevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.grey200),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primaryLight
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Center(
                            child: Text(
                              user.name
                                  .split(' ')
                                  .map((w) => w[0])
                                  .take(2)
                                  .join(),
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.name,
                                  style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textDark,
                                      letterSpacing: -0.3)),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                    '${user.role.icon}  ${user.role.label}',
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primary)),
                              ),
                              const SizedBox(height: 6),
                              Text(user.school,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textLight)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Account section
                  _SectionLabel(label: 'Account'),
                  const SizedBox(height: 10),
                  _InfoCard(items: [
                    _InfoItem(
                        icon: Icons.phone_outlined,
                        label: 'Phone',
                        value: user.phone),
                    _InfoItem(
                        icon: Icons.business_outlined,
                        label: 'School',
                        value: user.school),
                    _InfoItem(
                        icon: Icons.badge_outlined,
                        label: 'Role',
                        value: user.role.label),
                  ]),
                  const SizedBox(height: 20),

                  // DB stats (live)
                  _SectionLabel(label: 'Data'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.grey200),
                    ),
                    child: Consumer<StudentController>(
                      builder: (_, ctrl, __) => Row(
                        children: [
                          _DataStat(
                            label: 'Students',
                            value: '${ctrl.students.length}',
                            icon: Icons.people_rounded,
                            color: AppColors.primary,
                          ),
                          _DataStat(
                            label: 'Notes',
                            value: '',
                            icon: Icons.sticky_note_2_rounded,
                            color: AppColors.notesAccent,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // General
                  _SectionLabel(label: 'General'),
                  const SizedBox(height: 10),
                  _ActionCard(items: [
                    _ActionItem(
                        icon: Icons.notifications_none_rounded,
                        label: 'Notifications',
                        onTap: () {}),
                    _ActionItem(
                      icon: Icons.language_outlined,
                      label: 'Language',
                      trailing: const Text('English',
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textLight)),
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // Legal
                  _SectionLabel(label: 'Legal'),
                  const SizedBox(height: 10),
                  _ActionCard(items: [
                    _ActionItem(
                        icon: Icons.description_outlined,
                        label: 'Terms & Conditions',
                        onTap: () {}),
                    _ActionItem(
                        icon: Icons.privacy_tip_outlined,
                        label: 'Privacy Policy',
                        onTap: () {}),
                    _ActionItem(
                      icon: Icons.info_outline_rounded,
                      label: 'About',
                      trailing: const Text('v1.0.0',
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textLight)),
                      onTap: () {},
                    ),
                  ]),
                ],
              ),
            ),
          ),
          // Logout
          Container(
            color: AppColors.grey50,
            padding: EdgeInsets.fromLTRB(
                16, 12, 16, 12 + MediaQuery.of(context).padding.bottom),
            child: GestureDetector(
              onTap: () => _showLogoutSheet(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.errorBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.error.withOpacity(0.2)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded,
                        size: 18, color: AppColors.error),
                    SizedBox(width: 8),
                    Text('Log Out',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.error)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DataStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _DataStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value.isEmpty ? '—' : value,
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800, color: color)),
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textLight)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Shared profile widgets ────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label.toUpperCase(),
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.textLight,
            letterSpacing: 1.0),
      );
}

class _InfoCard extends StatelessWidget {
  final List<_InfoItem> items;
  const _InfoCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        children: items.asMap().entries.map((e) {
          final i = e.key;
          final item = e.value;
          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Icon(item.icon, size: 18, color: AppColors.grey500),
                    const SizedBox(width: 14),
                    Text(item.label,
                        style: const TextStyle(
                            fontSize: 14, color: AppColors.textLight)),
                    const Spacer(),
                    Text(item.value,
                        style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textDark,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              if (i < items.length - 1) const Divider(height: 1, indent: 48),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  const _InfoItem(
      {required this.icon, required this.label, required this.value});
}

class _ActionCard extends StatelessWidget {
  final List<_ActionItem> items;
  const _ActionCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        children: items.asMap().entries.map((e) {
          final i = e.key;
          final item = e.value;
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.vertical(
                  top: i == 0 ? const Radius.circular(16) : Radius.zero,
                  bottom: i == items.length - 1
                      ? const Radius.circular(16)
                      : Radius.zero,
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Icon(item.icon, size: 18, color: AppColors.grey500),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(item.label,
                            style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.textDark,
                                fontWeight: FontWeight.w500)),
                      ),
                      if (item.trailing != null) ...[
                        item.trailing!,
                        const SizedBox(width: 6),
                      ],
                      const Icon(Icons.chevron_right_rounded,
                          size: 18, color: AppColors.grey400),
                    ],
                  ),
                ),
              ),
              if (i < items.length - 1) const Divider(height: 1, indent: 48),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _ActionItem {
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback onTap;
  const _ActionItem(
      {required this.icon,
      required this.label,
      required this.onTap,
      this.trailing});
}

class _LogoutSheet extends StatelessWidget {
  final VoidCallback onConfirm;
  const _LogoutSheet({required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.fromLTRB(
          24, 0, 24, 24 + MediaQuery.of(context).padding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 14, bottom: 28),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
                color: AppColors.grey300,
                borderRadius: BorderRadius.circular(2)),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
                color: AppColors.errorBg,
                borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.logout_rounded,
                color: AppColors.error, size: 26),
          ),
          const SizedBox(height: 18),
          const Text('Log Out?',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: -0.4)),
          const SizedBox(height: 8),
          const Text(
            'You will be returned to the login screen\nand will need to verify via OTP again.',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 14, color: AppColors.textLight, height: 1.5),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                        color: AppColors.grey100,
                        borderRadius: BorderRadius.circular(14)),
                    child: const Center(
                      child: Text('Cancel',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMedium)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    onConfirm();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(14)),
                    child: const Center(
                      child: Text('Log Out',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModuleInfo {
  final IconData icon;
  final Color color;
  final Color bg;
  final String subtitle;
  const _ModuleInfo(
      {required this.icon,
      required this.color,
      required this.bg,
      required this.subtitle});
}
