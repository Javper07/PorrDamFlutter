import 'package:flutter/material.dart';

import '../../../core/app_colores.dart';
import '../models/participante.dart';

/// Fila de la clasificación: posición, avatar, nombre y puntos.
class FilaClasificacion extends StatelessWidget {
  const FilaClasificacion({
    super.key,
    required this.posicion,
    required this.participante,
  });

  final int posicion;
  final Participante participante;

  /// Color de la medalla para los tres primeros; null para el resto.
  Color? get _colorMedalla {
    switch (posicion) {
      case 1:
        return const Color(0xFFF5B301); // oro
      case 2:
        return const Color(0xFF9CA3AF); // plata
      case 3:
        return const Color(0xFFCD7F32); // bronce
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final medalla = _colorMedalla;
    final negrita = participante.esUsuario || posicion == 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        // La fila del usuario se resalta en verde claro.
        color: participante.esUsuario ? AppColores.verdeClaro : Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Posición (con círculo de color si es podio)
          CircleAvatar(
            radius: 13,
            backgroundColor: medalla ?? Colors.transparent,
            child: Text(
              '$posicion',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: medalla == null ? Colors.black87 : Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Avatar con la inicial del nombre
          CircleAvatar(
            radius: 16,
            backgroundColor: participante.esUsuario
                ? AppColores.verde
                : AppColores.grisClaro,
            child: participante.esUsuario
                ? const Icon(Icons.person, size: 18, color: Colors.white)
                : Text(
                    participante.nombre[0].toUpperCase(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              participante.nombre,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          // "if" dentro de la lista: el trofeo solo se añade para el líder.
          if (posicion == 1)
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.emoji_events, color: Color(0xFFF5B301)),
            ),
          Text(
            '${participante.puntos}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
