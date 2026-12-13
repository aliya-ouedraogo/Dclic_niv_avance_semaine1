import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';

/// VUE – Détail d'une émission. Les diffusions viennent du contrôleur
/// (donc du Modèle) : aucune génération aléatoire dans le widget.
class DetailPage extends StatelessWidget {
  final EmissionController controller;
  final Emission emission;

  const DetailPage({super.key, required this.controller, required this.emission});

  @override
  Widget build(BuildContext context) {
    final diffusions = controller.diffusionsPour(emission);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black26,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Seul le cœur se redessine quand le favori change.
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final fav = controller.estFavori(emission);
              return IconButton(
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () => controller.toggleFavori(emission),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: emission.heroTag,
            child: Image.asset(emission.imagePath,
                height: 300, width: double.infinity, fit: BoxFit.cover),
          ),
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emission.nom,
                    style: const TextStyle(color: Colors.white, fontSize: 24)),
                Text(emission.chaine,
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: diffusions.length,
              itemBuilder: (context, i) {
                final d = diffusions[i];
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Diffusion ${d.numero} -'),
                    IconButton(
                      icon: const Icon(Icons.volume_up),
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Lecture : ${emission.nom} – Diffusion ${d.numero}'),
                          duration: const Duration(seconds: 1),
                        ),
                      ),
                    ),
                    Text('Date: ${d.dateFormatee} · ${d.dureeFormatee}'),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
