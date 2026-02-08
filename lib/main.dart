import 'package:flutter/material.dart';
import 'views/auth/login_view.dart';
import 'views/teacher/teacher_dashboard.dart'; // ✅ create this file (I gave you code earlier)

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedPink = Color(0xFFEC4899);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Online Examination System',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedPink),
        scaffoldBackgroundColor: Colors.white,

        // ✅ AppBar like your Figma (white + no shadow)
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        // ✅ Buttons like Figma (rounded + pink)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: seedPink,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
        ),

        // ✅ Light borders / rounded inputs
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFF1F6), // light pink
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF8C1D9)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFF8C1D9)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: seedPink, width: 1.6),
          ),
        ),
      ),

      // ✅ keep your login as start
      home: const LoginView(),

      // ✅ optional routes (clean navigation later)
      routes: {
        '/teacher': (_) => const TeacherDashboard(),
      },
    );
  }
}
