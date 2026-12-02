import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_colores.dart';
import '../features/clasificacion/providers/puntos_provider.dart';

/// Marco de la ShellRoute (apartado 3.6): el ÚNICO Scaffold de las pestañas.
/// Recibe como child la pestaña activa.
/// Es ConsumerWidget solo para mostrar los puntos en la AppBar.
class ScaffoldPrincipal extends ConsumerWidget {
  const ScaffoldPrincipal({super.key, required this.child});

  final Widget child; // la pestaña activa

  static const _rutas = [
    '/jornadas',
    '/resultados',
    '/clasificacion',
    '/perfil',
    '/equipos',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ruta = GoRouterState.of(context).uri.path;
    final indice = _rutas.indexWhere(ruta.startsWith);
    final puntos = ref.watch(puntosTotalesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Porra DAM'),
        centerTitle: true,
        backgroundColor: AppColores.oscuro,
        foregroundColor: Colors.white,
        actions: [
          // Etiqueta con los puntos del usuario
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColores.verdeClaro,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$puntos pts',
                  style: const TextStyle(
                    color: AppColores.verde,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice < 0 ? 0 : indice,
        // go: navegación principal, cambia de pestaña sin apilar.
        onDestinationSelected: (i) => context.go(_rutas[i]),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Jornada',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_soccer),
            label: 'Resultados',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard),
            label: 'Clasificación',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield),
            label: 'Equipos',
          ),
        ],
      ),
    );
  }
}
