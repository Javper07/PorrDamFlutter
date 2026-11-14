import 'package:flutter/material.dart';

/// Un equipo: nombre, siglas y color para su "escudo" (un círculo con siglas,
/// así no usamos escudos reales).
class Equipo {
  const Equipo(this.nombre, this.siglas, this.color);

  final String nombre;
  final String siglas;
  final Color color;
}

/// Un partido de la jornada con su resultado oficial.
class Partido {
  const Partido({
    required this.local,
    required this.visitante,
    required this.golesLocal,
    required this.golesVisitante,
  });

  final Equipo local;
  final Equipo visitante;
  final int golesLocal;
  final int golesVisitante;
}

/// Lo que el usuario pronostica para un partido.
/// Es inmutable: para cambiarlo se crea uno nuevo.
class Pronostico {
  const Pronostico({this.local = 0, this.visitante = 0});

  final int local;
  final int visitante;
}
