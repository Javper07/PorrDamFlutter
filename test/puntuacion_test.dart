// Pruebas de puntosDe (apartado 3.12). Se ejecutan con: flutter test
import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/features/clasificacion/puntuacion.dart';
import 'package:porra_dam/features/jornada/models/partido.dart';
import 'package:porra_dam/features/jornada/models/pronostico.dart';

void main() {
  // Partido de prueba que acaba 2 - 1.
  const resultado = Partido(
    id: 1, jornada: 1, local: 'A', visitante: 'B',
    golesLocal: 2, golesVisitante: 1,
  );

  test('resultado exacto vale 8 puntos', () {
    const p = Pronostico(partidoId: 1, local: 2, visitante: 1);
    expect(puntosDe(p, resultado), 8);
  });

  test('acierta el ganador y los goles de un equipo: 4 puntos', () {
    const p = Pronostico(partidoId: 1, local: 3, visitante: 1);
    expect(puntosDe(p, resultado), 4);
  });

  test('solo acertar el ganador vale 2 puntos', () {
    const p = Pronostico(partidoId: 1, local: 3, visitante: 0);
    expect(puntosDe(p, resultado), 2);
  });

  test('acierta solo los goles de un equipo: 2 puntos', () {
    const p = Pronostico(partidoId: 1, local: 1, visitante: 1);
    expect(puntosDe(p, resultado), 2);
  });

  test('no acierta nada: 0 puntos', () {
    const p = Pronostico(partidoId: 1, local: 0, visitante: 3);
    expect(puntosDe(p, resultado), 0);
  });
}
