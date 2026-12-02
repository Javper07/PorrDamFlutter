import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_colores.dart';
import '../../bienvenida/providers/alias_provider.dart';
import '../../clasificacion/providers/puntos_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';

/// Pestaña Perfil. Devuelve solo contenido, sin Scaffold.
/// Lee el alias, los pronósticos y los puntos de los providers.
class PantallaPerfil extends ConsumerWidget {
  const PantallaPerfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textos = Theme.of(context).textTheme;
    final alias = ref.watch(aliasProvider);
    final puntos = ref.watch(puntosTotalesProvider);
    final numPronosticos = ref.watch(pronosticosProvider).length;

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
                leading: const Icon(Icons.star_outline),
                title: const Text('Puntos totales'),
                trailing: Text('$puntos pts'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text('Tus pronósticos'),
                trailing: Text('$numPronosticos'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () {
            // Borramos el alias y volvemos a la bienvenida.
            ref.read(aliasProvider.notifier).cambiar('');
            context.go('/bienvenida');
          },
          icon: const Icon(Icons.logout),
          label: const Text('Salir de la porra'),
        ),
      ],
    );
  }
}
