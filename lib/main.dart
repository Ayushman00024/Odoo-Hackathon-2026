import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'widgets/common_widgets.dart';

void main() {
  runApp(const TransitOpsApp());
}

class TransitOpsApp extends StatelessWidget {
  const TransitOpsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TransitOps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.navy,
          primary: AppColors.navy,
          secondary: AppColors.teal,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
