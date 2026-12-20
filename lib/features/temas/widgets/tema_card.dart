import 'package:flutter/material.dart';

import '../models/tema.dart';

IconData iconoDe(String nombre) {
  return switch (nombre) {
    'code' => Icons.code,
    'memory' => Icons.memory,
    'psychology' => Icons.psychology,
    'security' => Icons.security,
    _ => Icons.quiz,
  };
}

class TemaCard extends StatelessWidget {
  const TemaCard({super.key, required this.tema, required this.onTap});

  final Tema tema;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconoDe(tema.icono), size: 48, color: colores.primary),
              const SizedBox(height: 12),
              Text(
                tema.nombre,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
