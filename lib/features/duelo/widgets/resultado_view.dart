import 'package:flutter/material.dart';

class ResultadoView extends StatelessWidget {
  const ResultadoView({
    super.key,
    required this.puntaje,
    required this.total,
    required this.onReintentar,
    required this.onVolver,
  });

  final int puntaje;
  final int total;
  final VoidCallback onReintentar;
  final VoidCallback onVolver;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.emoji_events, size: 72),
          const SizedBox(height: 16),
          Text('Puntaje final', style: Theme.of(context).textTheme.titleMedium),
          Text('$puntaje / $total', style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 24),
          FilledButton(onPressed: onReintentar, child: const Text('Jugar de nuevo')),
          TextButton(onPressed: onVolver, child: const Text('Volver al inicio')),
        ],
      ),
    );
  }
}
