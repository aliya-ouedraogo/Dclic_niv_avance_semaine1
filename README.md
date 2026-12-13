# Lien github
https://github.com/aliya-ouedraogo/Dclic_niv_avance_semaine1.git

# Activité 1 – Version MVC : Application d'émissions de streaming

<img width="170" height="375" alt="accueil" src="https://github.com/user-attachments/assets/6c65518f-95c8-4fd5-a5d9-4f05aeac7777" />

<img width="173" height="374" alt="details" src="https://github.com/user-attachments/assets/533aae8d-db4d-46fa-b1a3-df990bdfd60c" />

Application Flutter qui affiche une grille réactive d'émissions, un écran de détail (animation Hero, diffusions aléatoires, favoris) et une barre de navigation inférieure, **organisée selon le modèle MVC**.

## Arborescence
```
lib/
├── main.dart                          # assemblage : crée le contrôleur et lance l'app
├── models/                            # MODÈLE (aucun import flutter/material)
│   ├── emission.dart                  #   données + règle de validité
│   ├── diffusion.dart                 #   données + formatage date/durée
│   └── diffusion_service.dart         #   génération aléatoire des diffusions
├── controllers/                       # CONTRÔLEUR
│   └── emission_controller.dart       #   ChangeNotifier : loadEmissions, getEmissions,
│                                      #   onEmissionSelected, diffusionsPour, toggleFavori
└── views/                             # VUE (aucune logique métier)
    ├── home_page.dart                 #   écran principal + navigation vers le détail
    ├── grille_emissions.dart          #   grille (liste + callback onTap)
    ├── carte_emission.dart            #   carte purement visuelle (Emission + onTap)
    └── detail_page.dart               #   détail + diffusions
test/mvc_test.dart                     # tests unitaires du modèle et du contrôleur
docs/schema_mvc.png                    # schéma des échanges
```

## Répartition des responsabilités
| Couche | Rôle | Ce qu'elle NE fait PAS |
|---|---|---|
| **Modèle** | Classes de données (`Emission`, `Diffusion`), règles métier (`estValide`), génération des diffusions (`DiffusionService`). | Aucun widget, `BuildContext`, `setState` ni navigation. |
| **Contrôleur** | Charge les données mockées, expose la liste, retourne l'émission choisie (`onEmissionSelected`), fournit les diffusions, gère les favoris, **notifie** la vue (`notifyListeners`). | Aucun widget, aucun `Navigator`. |
| **Vue** | Affiche les données reçues, capte les clics et les remonte (callback `onTap`, `toggleFavori`). La **navigation** (`Navigator.push`) est faite ici. | Aucun calcul métier, aucune génération de données. |

## Schéma des échanges
![Schéma MVC](streaming_mvc/docs/schema_mvc.png)

```mermaid
sequenceDiagram
    participant V as Vue (HomePage / DetailPage)
    participant C as Contrôleur (EmissionController)
    participant M as Modèle (Emission, DiffusionService)
    V->>C: ① onEmissionSelected(emission) / toggleFavori()
    C->>M: ② generer(emission), validité...
    M-->>C: ③ List<Diffusion>
    C-->>V: ④ notifyListeners() → la vue se redessine
    V->>V: Navigator.push(DetailPage)
```

## Exécuter et tester
```bash
cd streaming_mvc
flutter create .        # génère android/, ios/... (une seule fois, ne touche pas à lib/)
flutter pub get         # installe responsive_grid
flutter run             # lance l'application
flutter test            # lance les tests unitaires (test/mvc_test.dart)
```
Les images de `assets/images/` sont des **images provisoires** : remplacez-les par vos photos en gardant les mêmes noms de fichiers.

## Fonctionnalités supplémentaires
Favoris (cœur dans la page de détail, géré par le contrôleur), durée des diffusions, SnackBar au clic sur l'icône de volume.
