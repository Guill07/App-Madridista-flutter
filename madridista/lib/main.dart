import 'package:flutter/material.dart';
import 'routes/app_routes.dart';
import 'app_theme.dart';

void main() {
  runApp(const MadridistaApp());
}

class MadridistaApp extends StatelessWidget {
  const MadridistaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Madridista',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.temaMadridista,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}