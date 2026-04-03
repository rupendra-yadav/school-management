import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/database/app_database.dart';
import 'routes/app_router.dart';

// Features
import 'features/students/local/student_local_source.dart';
import 'features/students/repository/student_repository.dart';
import 'features/students/controller/student_controller.dart';

import 'features/attendance/local/attendance_local_source.dart';
import 'features/attendance/repository/attendance_repository.dart';
import 'features/attendance/controller/attendance_controller.dart';

import 'features/notes/local/notes_local_source.dart';
import 'features/notes/repository/notes_repository.dart';
import 'features/notes/controller/notes_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // ── Initialise single database instance ───────────────────────────────────
  final db = AppDatabase();

  runApp(SchoolManagementApp(db: db));
}

class SchoolManagementApp extends StatelessWidget {
  final AppDatabase db;
  const SchoolManagementApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    // ── Wire up all providers ─────────────────────────────────────────────────
    // Each controller gets its full dependency chain injected here.
    // The DB instance is shared — one connection for the whole app.
    return MultiProvider(
      providers: [
        // Students
        ChangeNotifierProvider(
          create: (_) => StudentController(
            StudentRepository(
              StudentLocalSource(db),
            ),
          ),
        ),

        // Attendance
        ChangeNotifierProvider(
          create: (_) => AttendanceController(
            AttendanceRepository(
              AttendanceLocalSource(db),
            ),
          ),
        ),

        // Notes
        ChangeNotifierProvider(
          create: (_) => NotesController(
            NotesRepository(
              NotesLocalSource(db),
            ),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'EduManage',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: '/',
      ),
    );
  }
}
