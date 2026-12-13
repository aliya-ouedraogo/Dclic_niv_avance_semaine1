import 'package:flutter/foundation.dart';

import '../models/diffusion.dart';
import '../models/diffusion_service.dart';
import '../models/emission.dart';

/// CONTRÔLEUR – Coordonne la Vue et le Modèle.
/// Aucun widget, aucun Navigator : il expose des données et des actions,
/// et notifie la Vue (ChangeNotifier) quand l'état change.
class EmissionController extends ChangeNotifier {
  EmissionController({DiffusionService? service})
      : _service = service ?? DiffusionService();

  final DiffusionService _service;
  final List<Emission> _emissions = [];
  final Set<int> _favoris = {};
  final Map<int, List<Diffusion>> _diffusionsParEmission = {};

  /// Construit les données simulées (mock).
  void loadEmissions() {
    _emissions
      ..clear()
      ..addAll(const [
        Emission(id: 1, nom: 'Documentaires', chaine: 'Radio 4', imagePath: 'assets/images/documentaires.jpg'),
        Emission(id: 2, nom: 'Tendances Mode', chaine: 'Radio 3', imagePath: 'assets/images/mode.jpg'),
        Emission(id: 3, nom: 'Enquêtes Criminelles', chaine: 'Radio 2', imagePath: 'assets/images/enquetes.jpg'),
        Emission(id: 4, nom: 'Match de Foot', chaine: 'Radio 5', imagePath: 'assets/images/foot.jpg'),
        Emission(id: 5, nom: 'Streaming Météo', chaine: 'Radio 1', imagePath: 'assets/images/meteo.jpg'),
        Emission(id: 6, nom: 'Que des news', chaine: 'Radio 4', imagePath: 'assets/images/news.jpg'),
      ].where((e) => e.estValide)); // règle métier du Modèle
    notifyListeners();
  }

  /// Liste (non modifiable) des émissions.
  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  /// Appelée quand l'utilisateur choisit une émission.
  /// Elle retourne l'émission : c'est la Vue qui déclenchera la navigation.
  Emission onEmissionSelected(Emission emission) => emission;

  /// Diffusions de l'émission (générées par le Modèle, puis mises en cache).
  List<Diffusion> diffusionsPour(Emission emission) =>
      _diffusionsParEmission.putIfAbsent(
          emission.id, () => _service.generer(emission));

  bool estFavori(Emission emission) => _favoris.contains(emission.id);

  void toggleFavori(Emission emission) {
    if (!_favoris.remove(emission.id)) _favoris.add(emission.id);
    notifyListeners();
  }
}
