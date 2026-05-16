import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/main_layout.dart';

void main() {
  runApp(const SpendLoggerApp());
}

class SpendLoggerApp extends StatelessWidget {
  const SpendLoggerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpendLogger',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16C07B), // Brand Green
          background: const Color(0xFFF8F9FA),
          primary: const Color(0xFF16C07B),
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: const Color(0xFF111827),
        ),
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: const MainLayout(),
    );
  }
}
