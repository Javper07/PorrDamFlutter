import 'package:flutter/material.dart';

import '../data/equipos_local.dart';
import '../models/equipo.dart';

/// Pestaña Equipos (opcional). Devuelve solo contenido, sin Scaffold.
class ListaEquipos extends StatefulWidget {
  const ListaEquipos({super.key});

  @override
  State<ListaEquipos> createState() => _ListaEquiposState();
}

class _ListaEquiposState extends State<ListaEquipos> {
  // El Future se crea UNA vez y se guarda (si no, la lista parpadea).
  late final Future<List<Equipo>> _futuro = cargarEquipos();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Equipo>>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final equipos = snapshot.data!;
        return ListView.builder(
          itemCount: equipos.length,
          itemBuilder: (context, i) {
            final e = equipos[i];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(e.color),
                child: Text(
                  e.iniciales,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
              title: Text(e.nombre),
            );
          },
        );
      },
    );
  }
}
