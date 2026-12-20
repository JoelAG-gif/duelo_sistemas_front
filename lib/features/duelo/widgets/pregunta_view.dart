import 'package:flutter/material.dart';

import 'opcion_button.dart';

/// Muestra una pregunta con sus opciones. Sirve para el modo práctica (local)
/// y para el duelo online: quien la usa decide el estado de cada opción.
class PreguntaView extends StatelessWidget {
  const PreguntaView({
    super.key,
    required this.texto,
    required this.opciones,
    required this.estados,
    required this.habilitado,
    required this.onSeleccionar,
  });

  final String texto;
  final List<String> opciones;
  final List<EstadoOpcion> estados;
  final bool habilitado;
  final void Function(int indice) onSeleccionar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(texto, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        for (var i = 0; i < opciones.length; i++)
          OpcionButton(
            texto: opciones[i],
            estado: estados[i],
            onTap: habilitado ? () => onSeleccionar(i) : null,
          ),
      ],
    );
  }
}
