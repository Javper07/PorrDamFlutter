import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pronostico.dart';

/// Pronósticos del jugador: clave = id del partido (apartado 3.3).
class PronosticosNotifier extends Notifier<Map<int, Pronostico>> {
  @override
  Map<int, Pronostico> build() => {}; // estado inicial: vacío

  void guardar(Pronostico p) {
    state = {...state, p.partidoId: p}; // mapa nuevo, no se muta
  }

  void borrar(int partidoId) {
    state = {...state}..remove(partidoId);
  }

  /// Borra todos los pronósticos (al empezar una jornada nueva).
  void reiniciar() {
    state = {};
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, Map<int, Pronostico>>(
  PronosticosNotifier.new,
);
