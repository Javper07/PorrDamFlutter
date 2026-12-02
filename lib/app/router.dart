import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/bienvenida/providers/alias_provider.dart';
import '../features/bienvenida/screens/pantalla_bienvenida.dart';
import '../features/clasificacion/screens/pantalla_clasificacion.dart';
import '../features/equipos/screens/lista_equipos.dart';
import '../features/jornada/screens/pantalla_jornada.dart';
import '../features/perfil/screens/pantalla_perfil.dart';
import '../features/resultados/screens/pantalla_resultados.dart';
import 'scaffold_principal.dart';

/// Tabla de rutas de la app (apartados 3.5 y 3.6).
/// Está en un provider para poder leer aliasProvider en el redirect.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/jornadas',
    // Antes de mostrar cualquier ruta: sin alias, a la bienvenida.
    redirect: (context, state) {
      final alias = ref.read(aliasProvider);
      final enBienvenida = state.matchedLocation == '/bienvenida';
      if (alias.isEmpty && !enBienvenida) return '/bienvenida'; // sin alias
      return null; // seguir
    },
    routes: [
      // Bienvenida FUERA de la ShellRoute: pantalla completa con su Scaffold.
      GoRoute(
        path: '/bienvenida',
        builder: (context, state) => const PantallaBienvenida(),
      ),
      // Las pestañas comparten un único Scaffold con la barra inferior.
      ShellRoute(
        builder: (context, state, child) => ScaffoldPrincipal(child: child),
        routes: [
          GoRoute(
            path: '/jornadas',
            builder: (context, state) => const PantallaJornada(),
          ),
          GoRoute(
            path: '/resultados',
            builder: (context, state) => const PantallaResultados(),
          ),
          GoRoute(
            path: '/clasificacion',
            builder: (context, state) => const PantallaClasificacion(),
          ),
          GoRoute(
            path: '/perfil',
            builder: (context, state) => const PantallaPerfil(),
          ),
          GoRoute(
            path: '/equipos',
            builder: (context, state) => const ListaEquipos(),
          ),
        ],
      ),
    ],
  );
});
