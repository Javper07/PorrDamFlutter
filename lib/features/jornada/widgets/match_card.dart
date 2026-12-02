import 'package:flutter/material.dart';

import '../models/partido.dart';
import '../models/pronostico.dart';
import 'marcador_selector.dart';

/// Tarjeta de un partido: dos filas (local y visitante), cada una con
/// su selector de goles. Es el widget que se repite en la lista.
class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.partido,
    required this.pronostico,
    required this.onChanged,
  });

  final Partido partido;

  /// null mientras el jugador no haya tocado este partido.
  final Pronostico? pronostico;

  /// null = jornada confirmada: ya no se puede cambiar el pronóstico.
  final ValueChanged<Pronostico>? onChanged;

  @override
  Widget build(BuildContext context) {
    // Si aún no hay pronóstico, los selectores empiezan en 0 - 0.
    final local = pronostico?.local ?? 0;
    final visitante = pronostico?.visitante ?? 0;
    final cambiar = onChanged; // copia local (puede ser null)

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          children: [
            _FilaEquipo(
              equipo: partido.local,
              goles: local,
              // Creamos un Pronostico nuevo cambiando solo los goles del local.
              onChanged: cambiar == null
                  ? null
                  : (goles) => cambiar(
                        Pronostico(
                          partidoId: partido.id,
                          local: goles,
                          visitante: visitante,
                        ),
                      ),
            ),
            _FilaEquipo(
              equipo: partido.visitante,
              goles: visitante,
              onChanged: cambiar == null
                  ? null
                  : (goles) => cambiar(
                        Pronostico(
                          partidoId: partido.id,
                          local: local,
                          visitante: goles,
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fila privada (empieza por _): nombre del equipo + selector.
class _FilaEquipo extends StatelessWidget {
  const _FilaEquipo({
    required this.equipo,
    required this.goles,
    required this.onChanged,
  });

  final String equipo;
  final int goles;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Expanded: el nombre ocupa todo el hueco que queda en la fila.
        Expanded(
          child: Text(equipo, overflow: TextOverflow.ellipsis),
        ),
        MarcadorSelector(valor: goles, onChanged: onChanged),
      ],
    );
  }
}
