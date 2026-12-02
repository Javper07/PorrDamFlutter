import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_colores.dart';
import '../data/partidos_local.dart';
import '../models/partido.dart';
import '../models/pronostico.dart';
import '../providers/partidos_jugados_provider.dart';
import '../providers/pronosticos_provider.dart';
import '../widgets/match_card.dart';

/// Pestaña Jornada. Devuelve solo su contenido: el Scaffold es el de la ShellRoute.
/// - Los partidos se leen de assets/datos/liga_db.json con FutureBuilder.
/// - Los pronósticos viven en pronosticosProvider (los leen otras pestañas).
/// Es ConsumerStatefulWidget: necesita State (para guardar el Future)
/// y ref (para los providers).
class PantallaJornada extends ConsumerStatefulWidget {
  const PantallaJornada({super.key});

  @override
  ConsumerState<PantallaJornada> createState() => _PantallaJornadaState();
}

class _PantallaJornadaState extends ConsumerState<PantallaJornada> {
  // El Future se crea UNA vez y se guarda (si no, la lista parpadea).
  late final Future<List<Partido>> _futuro = cargarPartidos();

  /// Confirma la jornada: guarda los pronósticos y genera los resultados.
  void _confirmar(List<Partido> partidos) {
    final notifier = ref.read(pronosticosProvider.notifier);
    final pronosticos = ref.read(pronosticosProvider);

    // Los partidos que no has tocado se ven como 0 - 0: los guardamos así.
    for (final partido in partidos) {
      if (pronosticos[partido.id] == null) {
        notifier.guardar(
          Pronostico(partidoId: partido.id, local: 0, visitante: 0),
        );
      }
    }

    // Resultados aleatorios: a partir de aquí ya aparecen en Resultados.
    ref.read(partidosJugadosProvider.notifier).generar(partidos);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Jornada confirmada')),
    );
    context.go('/resultados');
  }

  /// Borra pronósticos y resultados para jugar otra jornada.
  void _nuevaJornada() {
    ref.read(pronosticosProvider.notifier).reiniciar();
    ref.read(partidosJugadosProvider.notifier).reiniciar();
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    // ref.watch: si cambia un pronóstico, esta pantalla se repinta.
    final pronosticos = ref.watch(pronosticosProvider);
    // Si ya hay resultados, la jornada está confirmada.
    final confirmada = ref.watch(partidosJugadosProvider).isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cabecera
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jornada 1',
                style: textos.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Text('Tu porra para esta jornada'),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.event,
                    size: 16,
                    color: AppColores.gris,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Se cierra el: Sáb 12 oct · 16:00',
                    style: textos.bodySmall?.copyWith(color: AppColores.gris),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Lista de partidos. Expanded: un ListView dentro de una Column
        // necesita un alto acotado (si no: "unbounded height").
        Expanded(
          child: FutureBuilder<List<Partido>>(
            future: _futuro,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final partidos = snapshot.data!;
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: partidos.length,
                      itemBuilder: (context, i) {
                        final partido = partidos[i];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: MatchCard(
                            partido: partido,
                            // null si todavía no hay pronóstico
                            pronostico: pronosticos[partido.id],
                            // Confirmada: null y los botones se desactivan.
                            onChanged: confirmada
                                ? null
                                : (nuevo) => ref
                                    .read(pronosticosProvider.notifier)
                                    .guardar(nuevo),
                          ),
                        );
                      },
                    ),
                  ),
                  // Botón inferior: confirmar o empezar otra jornada.
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: confirmada
                            ? _nuevaJornada
                            : () => _confirmar(partidos),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          confirmada ? 'Jugar otra jornada' : 'Confirmar jornada',
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
