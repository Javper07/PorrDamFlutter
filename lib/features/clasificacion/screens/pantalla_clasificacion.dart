import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/app_colores.dart';
import '../../bienvenida/providers/alias_provider.dart';
import '../models/participante.dart';
import '../providers/puntos_provider.dart';
import '../widgets/fila_clasificacion.dart';

/// Pestaña Clasificación. Devuelve solo contenido, sin Scaffold.
/// Ya no recibe nada por parámetro: lee el alias y los puntos de los providers.
class PantallaClasificacion extends ConsumerWidget {
  const PantallaClasificacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = Theme.of(context).textTheme;
    final alias = ref.watch(aliasProvider);
    final puntosUsuario = ref.watch(puntosTotalesProvider);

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
