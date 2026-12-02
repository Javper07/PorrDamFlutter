/// Un partido de la jornada (apartado 3.4).
/// Los goles son null mientras el partido no se ha jugado.
class Partido {
  const Partido({
    required this.id,
    required this.jornada,
    required this.local,
    required this.visitante,
    this.golesLocal,
    this.golesVisitante,
  });

  final int id;
  final int jornada;
  final String local;
  final String visitante;
  final int? golesLocal;
  final int? golesVisitante;

  /// true cuando ya hay resultado oficial.
  bool get jugado => golesLocal != null && golesVisitante != null;

  /// Crea un Partido a partir de un mapa leído del JSON (apartado 3.7).
  factory Partido.fromJson(Map<String, dynamic> json) {
    return Partido(
      id: json['id'] as int,
      jornada: json['jornada'] as int,
      local: json['local'] as String,
      visitante: json['visitante'] as String,
      golesLocal: json['golesLocal'] as int?, // puede venir null
      golesVisitante: json['golesVisitante'] as int?,
    );
  }
}
