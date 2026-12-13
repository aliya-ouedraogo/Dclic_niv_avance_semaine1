import 'package:flutter_test/flutter_test.dart';
import 'package:streaming_mvc/controllers/emission_controller.dart';
import 'package:streaming_mvc/models/diffusion_service.dart';
import 'package:streaming_mvc/models/emission.dart';

void main() {
  const emission = Emission(
      id: 1, nom: 'Documentaires', chaine: 'Radio 4', imagePath: 'a.jpg');

  group('Modèle', () {
    test('génère 5 diffusions numérotées de 1 à 5, datées de 2023', () {
      final liste = DiffusionService().generer(emission);
      expect(liste.length, 5);
      expect(liste.map((d) => d.numero).toList()..sort(), [1, 2, 3, 4, 5]);
      expect(liste.every((d) => d.date.year == 2023), isTrue);
    });

    test('résultat reproductible pour une même émission', () {
      final a = DiffusionService().generer(emission);
      final b = DiffusionService().generer(emission);
      expect(a.map((d) => d.dateFormatee), b.map((d) => d.dateFormatee));
    });

    test('émission sans nom = invalide', () {
      const vide = Emission(id: 9, nom: ' ', chaine: 'R', imagePath: 'x');
      expect(vide.estValide, isFalse);
    });
  });

  group('Contrôleur', () {
    test('loadEmissions charge 6 émissions et notifie', () {
      final c = EmissionController();
      var notifie = 0;
      c.addListener(() => notifie++);
      c.loadEmissions();
      expect(c.getEmissions().length, 6);
      expect(notifie, 1);
    });

    test('onEmissionSelected retourne l\'émission choisie', () {
      expect(EmissionController().onEmissionSelected(emission), emission);
    });

    test('toggleFavori bascule l\'état et notifie', () {
      final c = EmissionController();
      var notifie = 0;
      c.addListener(() => notifie++);
      c.toggleFavori(emission);
      expect(c.estFavori(emission), isTrue);
      c.toggleFavori(emission);
      expect(c.estFavori(emission), isFalse);
      expect(notifie, 2);
    });
  });
}
