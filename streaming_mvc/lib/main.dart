import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  // Assemblage : on crée le contrôleur, on charge les données,
  // puis on le passe à la vue racine.
  final controller = EmissionController()..loadEmissions();
  runApp(MonApplication(controller: controller));
}

class MonApplication extends StatelessWidget {
  final EmissionController controller;

  const MonApplication({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Émissions en streaming (MVC)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.amber),
      home: HomePage(controller: controller),
    );
  }
}
