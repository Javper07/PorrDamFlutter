/// Un participante de la porra con sus puntos acumulados.
class Participante {
  const Participante({
    required this.nombre,
    required this.puntos,
    this.esUsuario = false,
  });

  final String nombre;
  final int puntos;

  /// true solo para la fila del propio usuario (se resalta en la lista).
  final bool esUsuario;
}

/// Compañeros de ejemplo (inventados) hasta que haya datos reales.
const List<Participante> otrosParticipantes = [
  Participante(nombre: 'Lucía R.', puntos: 45),
  Participante(nombre: 'PabloDev', puntos: 41),
  Participante(nombre: 'Nerea_K', puntos: 40),
  Participante(nombre: 'Hugo M.', puntos: 35),
  Participante(nombre: 'Aitana', puntos: 33),
  Participante(nombre: 'xavier.dev', puntos: 30),
  Participante(nombre: 'Iván G.', puntos: 27),
  Participante(nombre: 'Sara P.', puntos: 26),
  Participante(nombre: 'Dani_804', puntos: 19),
];
