import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/partido.dart';

/// Resultados oficiales de la jornada.
/// Empieza vacío: no hay resultados hasta que el jugador confirma la jornada.
/// Al confirmar, se generan resultados aleatorios (distintos en cada jornada).
class PartidosJugadosNotifier extends Notifier<List<Partido>> {
  final _random = Random();

  @override
  List<Partido> build() => []; // jornada sin confirmar: sin resultados

  /// Crea un resultado aleatorio (0 a 4 goles) para cada partido.
  void generar(List<Partido> partidos) {
    state = [
      for (final p in partidos)
        Partido(
          id: p.id,
          jornada: p.jornada,
          local: p.local,
          visitante: p.visitante,
          golesLocal: _random.nextInt(5), // número entre 0 y 4
          golesVisitante: _random.nextInt(5),
        ),
    ];
  }

  /// Borra los resultados para empezar una jornada nueva.
  void reiniciar() {
    state = [];
  }
}

final partidosJugadosProvider =
    NotifierProvider<PartidosJugadosNotifier, List<Partido>>(
  PartidosJugadosNotifier.new,
);
