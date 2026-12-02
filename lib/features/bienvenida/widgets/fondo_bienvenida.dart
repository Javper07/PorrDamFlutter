import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../../core/app_colores.dart';

/// Fondo de la bienvenida: foto + degradado oscuro para que el texto se lea.
class FondoBienvenida extends StatelessWidget {
  const FondoBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // El primer hijo del Stack queda al fondo.
        Image.asset(
          AppAssets.fondoEstadio,
          fit: BoxFit.cover,
          // Si la imagen no carga, se muestra un fondo liso en su lugar.
          errorBuilder: (context, error, stack) =>
              const ColoredBox(color: AppColores.oscuro),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black87],
            ),
          ),
        ),
      ],
    );
  }
}
