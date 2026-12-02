import 'package:flutter/material.dart';

/// Selector de goles con botones - y +.
/// No guarda estado: recibe el valor (los datos bajan) y avisa
/// con onChanged cuando el usuario lo cambia (los eventos suben).
class MarcadorSelector extends StatelessWidget {
  const MarcadorSelector({
    super.key,
    required this.valor,
    required this.onChanged,
  });

  final int valor;
  /// null = jornada confirmada: los botones se desactivan.
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    // Copia local para que Dart sepa que dentro del if no es null.
    final cambiar = onChanged;
    return Row(
      // min: la fila ocupa solo lo que necesitan sus hijos.
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          tooltip: 'Quitar gol',
          visualDensity: VisualDensity.compact,
          // Con onPressed a null el botón se desactiva: no hay goles negativos.
          onPressed: cambiar != null && valor > 0
              ? () => cambiar(valor - 1)
              : null,
        ),
        SizedBox(
          width: 24,
          child: Text(
            '$valor',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: 'Añadir gol',
          visualDensity: VisualDensity.compact,
          onPressed: cambiar != null && valor < 9
              ? () => cambiar(valor + 1)
              : null,
        ),
      ],
    );
  }
}
