import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'core/theme/colors.dart';
import 'shared/styles/text_styles.dart';

void main() {
  runApp(LabApp());
}

class LabApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 2 - Ejercicios',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.primary),
        textTheme: TextStyles.textTheme,
      ),
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
