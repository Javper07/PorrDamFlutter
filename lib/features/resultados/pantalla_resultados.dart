import 'package:flutter/material.dart';

import '../../core/app_colores.dart';
import '../jornada/jornada.dart';
import 'fila_resultado.dart';
import 'puntuacion.dart';

/// Pestaña 2 · Resultados. Devuelve solo contenido, sin Scaffold.
class PantallaResultados extends StatelessWidget {
  const PantallaResultados({
    super.key,
    required this.partidos,
    required this.pronosticos,
  });

  final List<Partido> partidos;

  /// Pronósticos guardados. Es null mientras no se haya pulsado "Guardar".
  final List<Pronostico>? pronosticos;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    // Copia local: así Dart sabe que dentro del if ya no puede ser null.
    final guardados = pronosticos;

    // Caso 1: todavía no hay porra guardada.
    if (guardados == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.sports_soccer,
                size: 64,
                color: AppColores.gris,
              ),
              const SizedBox(height: 16),
              Text(
                'Aún no has guardado tu porra',
                style: textos.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Ve a la pestaña Jornada, elige tus marcadores y pulsa '
                '"Guardar pronósticos".',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // Caso 2: hay porra guardada, mostramos resultados y puntos.
    final total = calcularPuntosJornada(partidos, guardados);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Resultados',
                style: textos.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'Jornada 1 · Resultados oficiales y puntos obtenidos',
                style: textos.bodySmall?.copyWith(color: AppColores.gris),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: partidos.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) => FilaResultado(
              partido: partidos[index],
              pronostico: guardados[index],
              puntos: calcularPuntos(partidos[index], guardados[index]),
            ),
          ),
        ),
        // Total de la jornada
        Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 12),
                  const Expanded(child: Text('Total jornada')),
                  Text(
                    '+$total pts',
                    style: textos.titleLarge?.copyWith(
                      color: AppColores.verde,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
