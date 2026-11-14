import 'package:flutter/material.dart';

import '../../core/app_colores.dart';
import '../jornada/jornada.dart';

/// Tarjeta de un resultado: marcador oficial, tu pronóstico y los puntos.
class FilaResultado extends StatelessWidget {
  const FilaResultado({
    super.key,
    required this.partido,
    required this.pronostico,
    required this.puntos,
  });

  final Partido partido;
  final Pronostico pronostico;
  final int puntos;

  @override
  Widget build(BuildContext context) {
    // Color del recuadro de puntos: verde si es pleno, rojo si es 0, gris el resto.
    final Color colorFondo;
    final Color colorTexto;
    if (puntos == 8) {
      colorFondo = AppColores.verdeClaro;
      colorTexto = AppColores.verde;
    } else if (puntos == 0) {
      colorFondo = AppColores.rojoClaro;
      colorTexto = AppColores.rojo;
    } else {
      colorFondo = AppColores.grisClaro;
      colorTexto = AppColores.gris;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LineaEquipo(
                    equipo: partido.local,
                    goles: partido.golesLocal,
                  ),
                  const SizedBox(height: 8),
                  _LineaEquipo(
                    equipo: partido.visitante,
                    goles: partido.golesVisitante,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tu porra: ${pronostico.local} - ${pronostico.visitante}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colorTexto),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Recuadro con los puntos del partido
            Container(
              width: 56,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: colorFondo,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                puntos > 0 ? '+$puntos' : '0',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colorTexto,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Línea privada: escudo + nombre + goles oficiales.
class _LineaEquipo extends StatelessWidget {
  const _LineaEquipo({required this.equipo, required this.goles});

  final Equipo equipo;
  final int goles;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        EscudoEquipo(equipo: equipo),
        const SizedBox(width: 12),
        Expanded(
          child: Text(equipo.nombre, overflow: TextOverflow.ellipsis),
        ),
        Text(
          '$goles',
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
