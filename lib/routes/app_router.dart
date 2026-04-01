import 'package:flutter/material.dart';
import 'package:school_management_app/features/user/profile_page.dart';
import '../models/user_model.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/fees/screens/fees_screens.dart';
import '../features/expense/screens/expense_screens.dart';
import '../features/salary/screens/salary_screens.dart';
import '../features/attendance/screens/attendance_screens.dart';
import '../features/engagement/screens/engagement_notes_screens.dart';
import '../features/dashboard/screens/reports_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }

  /// Navigate to a module screen based on module name
  static void navigateToModule(
      BuildContext context, String module, AppUser user) {
    Widget screen;

    switch (module) {
      case 'Fees':
        screen = const FeesListScreen();
        break;
      case 'Expenses':
        screen = const ExpenseListScreen();
        break;
      case 'Salary':
        screen = const SalaryListScreen();
        break;
      case 'Attendance':
        screen = AttendanceScreen(role: user.role);
        break;
      case 'Engagement':
        screen = const EngagementScreen();
        break;
      case 'Notes':
        screen = const NotesScreen();
        break;
      case 'Reports':
        screen = const ReportsScreen();
        break;
      case 'Profile':
        screen = ProfileScreen(user: user);
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => screen,
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}
