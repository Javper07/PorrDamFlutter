// Pruebas de las reglas de puntuación del enunciado.
// Se ejecutan con: flutter test
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/features/jornada/jornada.dart';
import 'package:porra_dam/features/resultados/resultados.dart';

void main() {
  // Partido de prueba que acaba 2 - 1.
  const partido = Partido(
    local: Equipo('Local', 'LOC', Colors.red),
    visitante: Equipo('Visitante', 'VIS', Colors.blue),
    golesLocal: 2,
    golesVisitante: 1,
  );

  test('resultado exacto: 8 puntos', () {
    expect(
      calcularPuntos(partido, const Pronostico(local: 2, visitante: 1)),
      8,
    );
  });

  test('acierta el ganador y los goles de un equipo: 4 puntos', () {
    expect(
      calcularPuntos(partido, const Pronostico(local: 3, visitante: 1)),
      4,
    );
  });

  test('acierta solo el ganador: 2 puntos', () {
    expect(
      calcularPuntos(partido, const Pronostico(local: 1, visitante: 0)),
      2,
    );
  });

  test('acierta solo los goles de un equipo: 2 puntos', () {
    expect(
      calcularPuntos(partido, const Pronostico(local: 1, visitante: 1)),
      2,
    );
  });

  test('no acierta nada: 0 puntos', () {
    expect(
      calcularPuntos(partido, const Pronostico(local: 0, visitante: 3)),
      0,
    );
  });
}
