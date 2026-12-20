import 'package:flutter/material.dart';

class Marcador extends StatelessWidget {
  const Marcador({
    super.key,
    required this.actual,
    required this.total,
    required this.puntaje,
  });

  /// Número de la pregunta actual, empezando en 1.
  final int actual;
  final int total;
  final int puntaje;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LinearProgressIndicator(value: total == 0 ? 0 : (actual - 1) / total),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Pregunta $actual de $total'),
            Text('Puntaje: $puntaje'),
          ],
        ),
      ],
    );
  }
}
