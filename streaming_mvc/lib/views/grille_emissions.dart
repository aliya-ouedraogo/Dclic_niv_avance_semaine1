import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../models/emission.dart';
import 'carte_emission.dart';

/// VUE – Grille réactive : reçoit une liste d'émissions et un callback onTap.
class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final void Function(Emission) onTap;

  const GrilleEmissions({super.key, required this.emissions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 150,
      minSpacing: 10,
      children: emissions
          .map((e) => CarteEmission(emission: e, onTap: () => onTap(e)))
          .toList(),
    );
  }
}
