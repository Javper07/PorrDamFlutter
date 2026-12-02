import '../jornada/models/partido.dart';
import '../jornada/models/pronostico.dart';

/// Puntos de un pronóstico (apartado 3.4). Función pura: sin Flutter ni providers.
///  - 8 puntos por el resultado exacto.
///  - Si no: +2 por acertar el 1X2 y +2 por cada equipo con los goles acertados.
/// Solo se llama con partidos ya jugados (goles distintos de null).
int puntosDe(Pronostico p, Partido r) {
  final gl = r.golesLocal!, gv = r.golesVisitante!;
  if (p.local == gl && p.visitante == gv) return 8; // resultado exacto
  var puntos = 0;
  if ((p.local - p.visitante).sign == (gl - gv).sign) puntos += 2; // 1X2
  if (p.local == gl) puntos += 2;
  if (p.visitante == gv) puntos += 2;
  return puntos;
}
