import 'package:flutter/material.dart';
import 'package:maringa_turista/core/config/routes.dart';
import 'package:maringa_turista/core/constants/app_colors.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primaria,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: AppColors.primaria,
          secondary: AppColors.secundaria,
          tertiary: AppColors.terciaria,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaria,
          foregroundColor: AppColors.branco,
          elevation: 1,
        ),
        iconTheme: const IconThemeData(color: AppColors.primaria),
      ),
    );
  }
}
