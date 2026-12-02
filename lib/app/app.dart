import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/app_colores.dart';
import 'router.dart';

/// Widget raíz: configura el tema y el router (apartado 3.5).
/// MaterialApp.router no lleva home: la primera pantalla la decide el router.
class PorraApp extends ConsumerWidget {
  const PorraApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Porra DAM',
      debugShowCheckedModeBanner: false,
      // El tema se define una vez y las pantallas lo leen con Theme.of(context).
      theme: ThemeData(
        fontFamily: 'Montserrat',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColores.verde),
        scaffoldBackgroundColor: AppColores.fondo,
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
      ),
      routerConfig: router,
    );
  }
}
