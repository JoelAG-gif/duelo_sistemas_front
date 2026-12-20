import 'package:flutter/material.dart';

enum EstadoOpcion { neutral, seleccionada, correcta, incorrecta }

class OpcionButton extends StatelessWidget {
  const OpcionButton({
    super.key,
    required this.texto,
    required this.estado,
    this.onTap,
  });

  final String texto;
  final EstadoOpcion estado;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = switch (estado) {
      EstadoOpcion.correcta => Colors.green.shade100,
      EstadoOpcion.incorrecta => Colors.red.shade100,
      EstadoOpcion.seleccionada => Theme.of(context).colorScheme.primaryContainer,
      EstadoOpcion.neutral => null,
    };

    return Card(
      color: color,
      child: ListTile(
        title: Text(texto),
        onTap: onTap,
      ),
    );
  }
}
