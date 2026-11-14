import 'package:flutter/material.dart';

import '../../core/app_colores.dart';
import '../clasificacion/clasificacion.dart';
import '../jornada/jornada.dart';
import '../perfil/perfil.dart';
import '../resultados/resultados.dart';

/// Scaffold compartido: AppBar + barra de navegación inferior.
/// De aquí cuelgan las cuatro pestañas, y ninguna monta su propio Scaffold.
///
/// También guarda el estado que necesitan varias pestañas a la vez
/// (los pronósticos): es el padre común más cercano de todas ellas.
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({
    super.key,
    required this.alias,
    required this.grupo,
  });

  final String alias;
  final String grupo;

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  /// Puntos que el usuario traía de jornadas anteriores (dato de ejemplo).
  static const int _puntosPrevios = 16;

  /// Pestaña seleccionada: 0 Jornada, 1 Resultados, 2 Clasificación, 3 Perfil.
  int _indice = 0;

  /// Lo que el usuario está tocando en Jornada. Empieza todo en 0 - 0.
  final List<Pronostico> _pronosticos = List.generate(
    partidosJornada1.length,
    (_) => const Pronostico(),
  );

  /// Copia de los pronósticos al pulsar "Guardar". null = aún no guardados.
  List<Pronostico>? _guardados;

  /// Puntos totales: los previos + los de esta jornada (si ya se guardó).
  int get _puntosTotales {
    final guardados = _guardados;
    if (guardados == null) return _puntosPrevios;
    return _puntosPrevios + calcularPuntosJornada(partidosJornada1, guardados);
  }

  void _cambiarPronostico(int indice, Pronostico nuevo) {
    // Todo cambio de estado va dentro de setState para que se repinte.
    setState(() {
      _pronosticos[indice] = nuevo;
    });
  }

  void _guardar() {
    setState(() {
      // List.of crea una copia: lo guardado no cambia si luego tocas Jornada.
      _guardados = List.of(_pronosticos);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pronósticos guardados')),
    );
  }

  /// Devuelve el contenido de la pestaña seleccionada.
  Widget _contenido() {
    switch (_indice) {
      case 0:
        return PantallaJornada(
          partidos: partidosJornada1,
          pronosticos: _pronosticos,
          onPronosticoCambiado: _cambiarPronostico,
          onGuardar: _guardar,
        );
      case 1:
        return PantallaResultados(
          partidos: partidosJornada1,
          pronosticos: _guardados,
        );
      case 2:
        return PantallaClasificacion(
          alias: widget.alias,
          puntosUsuario: _puntosTotales,
        );
      default:
        return PantallaPerfil(
          alias: widget.alias,
          grupo: widget.grupo,
          puntos: _puntosTotales,
          haGuardado: _guardados != null,
          // pop quita esta pantalla de la pila y vuelve a Bienvenida.
          onSalir: () => Navigator.pop(context),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Porra DAM'),
        centerTitle: true,
        backgroundColor: AppColores.oscuro,
        foregroundColor: Colors.white,
        actions: [
          // Etiqueta con los puntos del usuario
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColores.verdeClaro,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_puntosTotales pts',
                  style: const TextStyle(
                    color: AppColores.verde,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: _contenido(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (indice) => setState(() => _indice = indice),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Jornada',
          ),
          NavigationDestination(
            icon: Icon(Icons.sports_soccer),
            label: 'Resultados',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard),
            label: 'Clasificación',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
