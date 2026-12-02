import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_colores.dart';
import '../../clasificacion/providers/puntos_provider.dart';
import '../../clasificacion/puntuacion.dart';
import '../../jornada/providers/partidos_jugados_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';
import '../widgets/fila_resultado.dart';

/// Pestaña Resultados. Devuelve solo contenido, sin Scaffold.
/// Muestra los partidos ya jugados, tu pronóstico y los puntos (puntosDe).
/// El total sale de puntosTotalesProvider: no se guarda en ninguna variable.
class PantallaResultados extends ConsumerWidget {
  const PantallaResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = Theme.of(context).textTheme;
    final partidos = ref.watch(partidosJugadosProvider);
    final pronosticos = ref.watch(pronosticosProvider);
    final total = ref.watch(puntosTotalesProvider);

    // Caso 1: la jornada no está confirmada, todavía no hay resultados.
    if (partidos.isEmpty) {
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
                'Aún no has confirmado la jornada',
                style: textos.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Ve a la pestaña Jornada, elige tus marcadores y pulsa '
                '"Confirmar jornada".',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // Caso 2: jornada confirmada, mostramos resultados y puntos.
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
            itemBuilder: (context, index) {
              final partido = partidos[index];
              final p = pronosticos[partido.id]; // null si no lo pronosticaste
              return FilaResultado(
                partido: partido,
                pronostico: p,
                puntos: p == null ? 0 : puntosDe(p, partido),
              );
            },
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
                  const Expanded(child: Text('Puntos totales')),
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
