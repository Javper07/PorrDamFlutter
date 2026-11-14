// Desde otra feature se importa el barrel, no los archivos sueltos.
import '../jornada/jornada.dart';

/// Devuelve 1 si gana el local, 0 si hay empate y -1 si gana el visitante.
int _signo(int golesLocal, int golesVisitante) {
  return (golesLocal - golesVisitante).sign;
}

/// Puntos de un pronóstico según las reglas del enunciado:
///  - 8 puntos por el resultado exacto.
///  - Si no es exacto: +2 por acertar el 1X2 y +2 por cada equipo
///    cuyos goles se hayan acertado.
int calcularPuntos(Partido partido, Pronostico pronostico) {
  final aciertaLocal = pronostico.local == partido.golesLocal;
  final aciertaVisitante = pronostico.visitante == partido.golesVisitante;

  if (aciertaLocal && aciertaVisitante) return 8;

  var puntos = 0;
  final signoReal = _signo(partido.golesLocal, partido.golesVisitante);
  final signoPorra = _signo(pronostico.local, pronostico.visitante);
  if (signoReal == signoPorra) puntos += 2;
  if (aciertaLocal) puntos += 2;
  if (aciertaVisitante) puntos += 2;
  return puntos;
}

/// Suma los puntos de toda la jornada.
int calcularPuntosJornada(
  List<Partido> partidos,
  List<Pronostico> pronosticos,
) {
  var total = 0;
  for (var i = 0; i < partidos.length; i++) {
    total += calcularPuntos(partidos[i], pronosticos[i]);
  }
  return total;
}
