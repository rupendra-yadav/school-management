import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../auth/auth_service.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final role = authService.role ?? 'User';

    return Scaffold(
      appBar: AppBar(
        title: Text('$role Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authService.logout(),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text('Welcome, ${authService.email}!', style: Theme.of(context).textTheme.headlineSmall),
             const SizedBox(height: 10),
             if (role == 'TEACHER') ...[
               ElevatedButton(
                 onPressed: () {
                   // Navigate to Mark Attendance
                   Navigator.pushNamed(context, '/mark-attendance');
                 },
                 child: const Text('Mark Attendance'),
               ),
               ElevatedButton(
                 onPressed: () {
                    // Navigate to View Attendance
                 },
                 child: const Text('View Reports'),
               ),
             ] else if (role == 'SCHOOL_ADMIN' || role == 'SUPER_ADMIN') ...[
                const Text('Admin Panels Coming Soon'),
             ]
          ],
        ),
      ),
    );
  }
}
