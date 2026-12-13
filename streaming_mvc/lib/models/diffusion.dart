/// MODÈLE – Une diffusion (épisode) d'une émission.
class Diffusion {
  final int numero;
  final DateTime date;
  final int dureeMinutes;

  const Diffusion({
    required this.numero,
    required this.date,
    required this.dureeMinutes,
  });

  /// Date lisible, ex. « 2023-9-28 ».
  String get dateFormatee =>
      '${date.year}-${date.month}-${date.day.toString().padLeft(2, '0')}';

  /// Durée lisible, ex. « 1 h 05 » ou « 45 min ».
  String get dureeFormatee {
    if (dureeMinutes < 60) return '$dureeMinutes min';
    final h = dureeMinutes ~/ 60;
    final m = (dureeMinutes % 60).toString().padLeft(2, '0');
    return '$h h $m';
  }
}
