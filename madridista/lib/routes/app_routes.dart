import 'package:flutter/material.dart';
import '../screens/detalles_screen.dart';
import '../screens/home_screen.dart';
import '../screens/info_screen.dart';
import '../screens/plantilla_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String detalles = '/detalles';
  static const String plantilla = '/plantilla';
  static const String info = '/info';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    detalles: (context) => const DetallesScreen(),
    plantilla: (context) => const PlantillaScreen(),
    info: (context) => const InfoScreen(),
  };
}