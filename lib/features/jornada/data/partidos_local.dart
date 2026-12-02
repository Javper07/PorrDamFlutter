import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/partido.dart';

/// Lee los partidos de assets/datos/liga_db.json (apartado 3.7).
/// La raíz del archivo es un mapa y la lista está en datos['partidos'].
Future<List<Partido>> cargarPartidos() async {
  final texto = await rootBundle.loadString('assets/datos/liga_db.json');
  final datos = jsonDecode(texto) as Map<String, dynamic>;
  final lista = datos['partidos'] as List;
  return lista
      .map((e) => Partido.fromJson(e as Map<String, dynamic>))
      .toList();
}
