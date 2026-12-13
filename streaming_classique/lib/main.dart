// ============================================================
// Activité n°1 – Version CLASSIQUE (tout le code dans un fichier)
// Application d'émissions de streaming
// ============================================================
import 'dart:math';

import 'package:flutter/material.dart';
// Package de grille réactive : flutter pub add responsive_grid
import 'package:responsive_grid/responsive_grid.dart';

void main() => runApp(const MonApplication());

/// Point d'entrée : configure le MaterialApp (titre, thème, page d'accueil).
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Émissions en streaming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.amber),
      home: const MapremierePage(),
    );
  }
}

/// Page d'accueil : AppBar + grille d'émissions + BottomNavigationBar.
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  // Onglet sélectionné dans la barre de navigation (Accueil / Recherche / Profil).
  int _indexCourant = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber, // barre de couleur amber
        leading: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      // Le contenu est centré dans la page.
      body: const Center(child: partieGrilleImage()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexCourant,
        onTap: (i) => setState(() => _indexCourant = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

/// Grille réactive des émissions (ResponsiveGridList).
class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 150, // largeur souhaitée d'une cellule (px)
      minSpacing: 10, // espacement minimal entre les cellules
      children: const [
        IdentificationStreaming(
          tagStream: 'Streaming Documentaires',
          imageStream: 'assets/images/documentaires.jpg',
          NomStream: 'Documentaires',
          ChaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Mode',
          imageStream: 'assets/images/mode.jpg',
          NomStream: 'Tendances Mode',
          ChaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Enquetes',
          imageStream: 'assets/images/enquetes.jpg',
          NomStream: 'Enquêtes Criminelles',
          ChaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Foot',
          imageStream: 'assets/images/foot.jpg',
          NomStream: 'Match de Foot',
          ChaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Meteo',
          imageStream: 'assets/images/meteo.jpg',
          NomStream: 'Streaming Météo',
          ChaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming News',
          imageStream: 'assets/images/news.jpg',
          NomStream: 'Que des news',
          ChaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}

/// Widget réutilisable : une « carte » d'émission cliquable.
class IdentificationStreaming extends StatelessWidget {
  final String tagStream; // tag unique de l'animation Hero
  final String imageStream; // chemin de l'image
  final String NomStream; // nom de l'émission
  final String ChaineRadio; // nom de la chaîne radio

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      // Décoration : forme arrondie + ombre pour l'effet de relief.
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: GestureDetector(
          // Au clic : navigation vers la page de détails.
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  NomStream: NomStream,
                  ChaineRadio: ChaineRadio,
                ),
              ),
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Hero : transition fluide de l'image vers la page de détails.
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NomStream,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ChaineRadio,
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Page de détails d'une émission : image Hero, titre, liste de diffusions.
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    // Générateur seedé avec le tag : les valeurs « aléatoires » restent
    // stables à chaque reconstruction du widget (StatelessWidget).
    final rnd = Random(tagStream.codeUnits.fold<int>(0, (a, b) => a + b));
    final numeros = [1, 2, 3, 4, 5]..shuffle(rnd);
    final dates = numeros
        .map((_) => DateTime(2023, 1 + rnd.nextInt(12), 1 + rnd.nextInt(28)))
        .toList();

    String formater(DateTime d) =>
        '${d.year}-${d.month}-${d.day.toString().padLeft(2, '0')}';

    return Scaffold(
      extendBodyBehindAppBar: true, // l'image passe sous l'AppBar
      appBar: AppBar(
        backgroundColor: Colors.black26,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Bandeau violet : nom de l'émission + chaîne radio.
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(NomStream,
                    style: const TextStyle(color: Colors.white, fontSize: 24)),
                Text(ChaineRadio,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          // Liste des diffusions.
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: numeros.length,
              itemBuilder: (context, i) => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Diffusion ${numeros[i]} -'),
                  IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () =>
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('Lecture : $NomStream – Diffusion ${numeros[i]}'),
                      duration: const Duration(seconds: 1),
                    )),
                  ),
                  Text('Date: ${formater(dates[i])}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
