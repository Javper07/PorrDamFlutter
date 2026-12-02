/// Lo que el jugador pronostica para un partido (apartado 3.3).
/// Es inmutable: para cambiarlo se crea uno nuevo.
class Pronostico {
  const Pronostico({
    required this.partidoId,
    required this.local,
    required this.visitante,
  });

  final int partidoId;
  final int local; // goles que pronosticas al equipo local
  final int visitante; // goles que pronosticas al visitante
}
