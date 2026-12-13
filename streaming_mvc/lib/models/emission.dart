/// MODÈLE – Une émission de streaming.
/// Classe de données pure : aucun import Flutter.
class Emission {
  final int id;
  final String nom;
  final String chaine;
  final String imagePath;

  const Emission({
    required this.id,
    required this.nom,
    required this.chaine,
    required this.imagePath,
  });

  /// Tag unique pour l'animation Hero (liste -> détail).
  String get heroTag => 'emission-$id';

  /// Règle métier : une émission est valide si son nom et son image sont renseignés.
  bool get estValide => nom.trim().isNotEmpty && imagePath.trim().isNotEmpty;
}
