import 'package:flutter/material.dart';

import 'core/app_colores.dart';
import 'features/bienvenida/bienvenida.dart';

void main() {
  runApp(const PorraApp());
}

/// Widget raíz de la app: configura el tema y la primera pantalla.
class PorraApp extends StatelessWidget {
  const PorraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      // Bienvenida es una pantalla independiente, con su propio Scaffold.
      home: const PantallaBienvenida(),
    );
  }
}
