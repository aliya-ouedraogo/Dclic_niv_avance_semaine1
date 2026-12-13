# Activité 1 – Version classique

Application Flutter d'émissions de streaming (tout le code dans `lib/main.dart`).

## Exécuter
```bash
cd streaming_classique
flutter create .        # génère android/, ios/... (une seule fois, ne touche pas à lib/)
flutter pub get         # installe responsive_grid
flutter run
```
Les images de `assets/images/` sont des **images provisoires** : remplacez-les par vos propres photos en gardant les mêmes noms (ou modifiez les chemins dans `partieGrilleImage`).

## Classes
`MonApplication` → `MapremierePage` → `partieGrilleImage` → `IdentificationStreaming` → (Navigator.push + Hero) → `AlbumStreaming`.
