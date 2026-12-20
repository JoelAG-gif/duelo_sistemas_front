import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'rutas.dart';

/// Botón "atrás" que también funciona cuando la pantalla se abrió desde un
/// deep link y no hay pantalla anterior en la pila.
Widget botonVolver(BuildContext context) {
  return IconButton(
    icon: const Icon(Icons.arrow_back),
    tooltip: 'Volver',
    onPressed: () {
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(Rutas.inicio);
      }
    },
  );
}
