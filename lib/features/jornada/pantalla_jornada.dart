import 'package:flutter/material.dart';

import '../../core/app_colores.dart';
import 'match_card.dart';
import 'partido.dart';

/// Pestaña 1 · Jornada.
/// No monta Scaffold: devuelve solo su contenido (una Column).
/// Tampoco guarda estado: los pronósticos viven en PantallaPrincipal,
/// porque también los necesitan Resultados y Clasificación.
class PantallaJornada extends StatelessWidget {
  const PantallaJornada({
    super.key,
    required this.partidos,
    required this.pronosticos,
    required this.onPronosticoCambiado,
    required this.onGuardar,
  });

  final List<Partido> partidos;
  final List<Pronostico> pronosticos;

  /// Avisa al padre de qué partido (índice) ha cambiado y su nuevo pronóstico.
  final void Function(int indice, Pronostico nuevo) onPronosticoCambiado;
  final VoidCallback onGuardar;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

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
        // Lista de partidos. Expanded le da todo el alto que sobra.
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: partidos.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) => MatchCard(
              partido: partidos[index],
              pronostico: pronosticos[index],
              onChanged: (nuevo) => onPronosticoCambiado(index, nuevo),
            ),
          ),
        ),
        // Botón de guardar
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onGuardar,
              style: FilledButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Guardar pronósticos'),
            ),
          ),
        ),
      ],
    );
  }
}
