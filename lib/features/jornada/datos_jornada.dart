import 'package:flutter/material.dart';

import 'partido.dart';

/// Datos de ejemplo de la jornada 1 (todavía no hay API: llegará en otra unidad).
/// Los goles son el resultado oficial que se verá en la pantalla Resultados.
const List<Partido> partidosJornada1 = [
  Partido(
    local: Equipo('Atlético Madrid', 'ATM', Color(0xFFC62828)),
    visitante: Equipo('Real Madrid', 'RMA', Color(0xFF5C6BC0)),
    golesLocal: 2,
    golesVisitante: 1,
  ),
  Partido(
    local: Equipo('FC Barcelona', 'BAR', Color(0xFF1A237E)),
    visitante: Equipo('Villarreal CF', 'VIL', Color(0xFFF9A825)),
    golesLocal: 3,
    golesVisitante: 0,
  ),
  Partido(
    local: Equipo('Sevilla FC', 'SEV', Color(0xFFD32F2F)),
    visitante: Equipo('Real Sociedad', 'RSO', Color(0xFF1565C0)),
    golesLocal: 1,
    golesVisitante: 1,
  ),
  Partido(
    local: Equipo('Betis', 'BET', Color(0xFF2E7D32)),
    visitante: Equipo('Valencia CF', 'VAL', Color(0xFFEF6C00)),
    golesLocal: 2,
    golesVisitante: 1,
  ),
  Partido(
    local: Equipo('Athletic Club', 'ATH', Color(0xFFB71C1C)),
    visitante: Equipo('Celta de Vigo', 'CEL', Color(0xFF0288D1)),
    golesLocal: 1,
    golesVisitante: 0,
  ),
];
