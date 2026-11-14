import 'package:flutter/material.dart';

import 'escudo_equipo.dart';
import 'marcador_selector.dart';
import 'partido.dart';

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
  final Pronostico pronostico;
  final ValueChanged<Pronostico> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          children: [
            _FilaEquipo(
              equipo: partido.local,
              goles: pronostico.local,
              // Creamos un Pronostico nuevo cambiando solo los goles del local.
              onChanged: (goles) => onChanged(
                Pronostico(local: goles, visitante: pronostico.visitante),
              ),
            ),
            _FilaEquipo(
              equipo: partido.visitante,
              goles: pronostico.visitante,
              onChanged: (goles) => onChanged(
                Pronostico(local: pronostico.local, visitante: goles),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fila privada (empieza por _): escudo + nombre + selector.
class _FilaEquipo extends StatelessWidget {
  const _FilaEquipo({
    required this.equipo,
    required this.goles,
    required this.onChanged,
  });

  final Equipo equipo;
  final int goles;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        EscudoEquipo(equipo: equipo),
        const SizedBox(width: 12),
        // Expanded: el nombre ocupa todo el hueco que queda en la fila.
        Expanded(
          child: Text(equipo.nombre, overflow: TextOverflow.ellipsis),
        ),
        MarcadorSelector(valor: goles, onChanged: onChanged),
      ],
    );
  }
}
