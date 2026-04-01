import 'package:flutter/material.dart';
import 'package:school_management_app/core/database/app_database.dart';
import 'package:school_management_app/core/theme/app_theme.dart';
import 'package:school_management_app/routes/app_router.dart';
// import 'package:flutter/services.dart';
// import 'core/theme/app_theme.dart';
// import 'routes/app_router.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//       systemNavigationBarColor: Colors.white,
//       systemNavigationBarIconBrightness: Brightness.dark,
//     ),
//   );
//   runApp(const SchoolManagementApp());
// }

class SchoolManagementApp extends StatelessWidget {
  const SchoolManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduManage',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: '/',
    );
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();

  await db.insertDummyFees();

  final fees = await db.watchFees().first;
  print(fees);

  runApp(const SchoolManagementApp());
}
