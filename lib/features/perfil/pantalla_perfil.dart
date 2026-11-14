import 'package:flutter/material.dart';

import '../../core/app_colores.dart';

/// Pestaña 4 · Perfil. Devuelve solo contenido, sin Scaffold.
class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({
    super.key,
    required this.alias,
    required this.grupo,
    required this.puntos,
    required this.haGuardado,
    required this.onSalir,
  });

  final String alias;
  final String grupo;
  final int puntos;
  final bool haGuardado;
  final VoidCallback onSalir;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 44,
          backgroundColor: AppColores.verde,
          child: Icon(Icons.person, size: 48, color: Colors.white),
        ),
        const SizedBox(height: 12),
        Text(
          alias,
          textAlign: TextAlign.center,
          style: textos.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.groups_outlined),
                title: const Text('Grupo'),
                trailing: Text(grupo),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.star_outline),
                title: const Text('Puntos totales'),
                trailing: Text('$puntos pts'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text('Porra de la jornada 1'),
                trailing: Text(haGuardado ? 'Guardada' : 'Pendiente'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: onSalir,
          icon: const Icon(Icons.logout),
          label: const Text('Salir de la porra'),
        ),
      ],
    );
  }
}
