import 'package:flutter/material.dart';
import 'package:solemne1_desarrollo_appv2/screens/screens.dart';

class AppRoutes {
  static const initialRoute = '/home';
  static Map<String, Widget Function(BuildContext)> routes = {
    '/home': (BuildContext context) => const HomeScreen(),
    '/ciencia': (BuildContext context) => const CienciaScreen(),
    '/animales': (BuildContext context) => const AnimalesScreen(),
    '/historia': (BuildContext context) => const HistoriaScreen(),
    '/medioambiente': (BuildContext context) => const MedioAmbienteScreen(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => const ErrorScreen());
  }
}
