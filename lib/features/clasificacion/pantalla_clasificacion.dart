import 'package:flutter/material.dart';

import '../../core/app_colores.dart';
import 'fila_clasificacion.dart';
import 'participante.dart';

/// Pestaña 3 · Clasificación. Devuelve solo contenido, sin Scaffold.
class PantallaClasificacion extends StatelessWidget {
  const PantallaClasificacion({
    super.key,
    required this.alias,
    required this.puntosUsuario,
  });

  final String alias;
  final int puntosUsuario;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    // Lista completa: los compañeros + el usuario, ordenada de más a menos puntos.
    final ranking = [
      ...otrosParticipantes,
      Participante(
        nombre: 'Tú · $alias',
        puntos: puntosUsuario,
        esUsuario: true,
      ),
    ];
    ranking.sort((a, b) => b.puntos.compareTo(a.puntos));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Clasificación',
            style: textos.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        // Cabecera de la tabla
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 4),
          child: Row(
            children: [
              Text('#', style: textos.bodySmall),
              const SizedBox(width: 32),
              Expanded(child: Text('Participante', style: textos.bodySmall)),
              Text('Puntos', style: textos.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            itemCount: ranking.length,
            separatorBuilder: (context, index) => const SizedBox(height: 6),
            itemBuilder: (context, index) => FilaClasificacion(
              posicion: index + 1, // index empieza en 0
              participante: ranking[index],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Text(
            'Sin dinero de por medio: solo cuenta la clasificación.',
            style: textos.bodySmall?.copyWith(color: AppColores.gris),
          ),
        ),
      ],
    );
  }
}
