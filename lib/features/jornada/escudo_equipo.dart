import 'package:flutter/material.dart';

import 'partido.dart';

/// "Escudo" de un equipo: círculo de color con sus siglas.
class EscudoEquipo extends StatelessWidget {
  const EscudoEquipo({super.key, required this.equipo});

  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: equipo.color,
      child: Text(
        equipo.siglas,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
