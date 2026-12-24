import 'package:flutter/material.dart';

import 'screens/login.dart';

void main() => runApp(const FitizBabyApp());

class FitizBabyApp extends StatelessWidget {
  const FitizBabyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitizBaby',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF22C55E),
          primary: const Color(0xFF16A34A),
          surface: const Color(0xFFFAFAFA),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF18181B),
          elevation: 0,
        ),
      ),
      home: Login(),
    );
  }
}
