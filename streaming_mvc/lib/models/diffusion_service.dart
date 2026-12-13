import 'dart:math';

import 'diffusion.dart';
import 'emission.dart';

/// MODÈLE – Service de génération (aléatoire) des diffusions d'une émission.
/// Logique métier pure, testable sans Flutter.
class DiffusionService {
  /// Génère [nombre] diffusions numérotées dans un ordre aléatoire.
  /// Sans [random], le générateur est « seedé » avec l'id de l'émission :
  /// le résultat est donc reproductible pour une même émission.
  List<Diffusion> generer(Emission emission, {int nombre = 5, Random? random}) {
    final rnd = random ?? Random(emission.id);
    final numeros = List<int>.generate(nombre, (i) => i + 1)..shuffle(rnd);
    return numeros
        .map((n) => Diffusion(
              numero: n,
              date: DateTime(2023, 1 + rnd.nextInt(12), 1 + rnd.nextInt(28)),
              dureeMinutes: 20 + rnd.nextInt(70),
            ))
        .toList();
  }
}
