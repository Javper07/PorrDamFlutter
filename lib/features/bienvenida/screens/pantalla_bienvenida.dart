import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_colores.dart';
import '../providers/alias_provider.dart';
import '../widgets/fondo_bienvenida.dart';

/// Pantalla 0 · Bienvenida. Va FUERA de la ShellRoute: tiene su propio Scaffold.
/// Es ConsumerStatefulWidget porque necesita ref (para aliasProvider)
/// y además un TextEditingController, que hay que liberar en dispose().
class PantallaBienvenida extends ConsumerStatefulWidget {
  const PantallaBienvenida({super.key});

  @override
  ConsumerState<PantallaBienvenida> createState() => _PantallaBienvenidaState();
}

class _PantallaBienvenidaState extends ConsumerState<PantallaBienvenida> {
  // La clave permite validar todos los campos del Form a la vez.
  final _formKey = GlobalKey<FormState>();
  final _aliasController = TextEditingController();

  @override
  void dispose() {
    _aliasController.dispose();
    super.dispose();
  }

  void _entrar() {
    // validate() ejecuta el validator de cada campo; si alguno falla, no seguimos.
    if (!_formKey.currentState!.validate()) return;

    // 1) Guardamos el alias en el provider (ref.read: es un evento, no build).
    ref.read(aliasProvider.notifier).cambiar(_aliasController.text);
    // 2) redirect solo se evalúa al navegar: vamos a /jornadas de forma explícita.
    context.go('/jornadas');
  }

  // Validador del campo alias.
  String? _obligatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null; // null = válido
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const FondoBienvenida(),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              // El scroll evita que el teclado tape el formulario.
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.sports_soccer,
                      size: 72,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    // Text.rich permite dos colores en el mismo texto.
                    Text.rich(
                      const TextSpan(
                        text: 'Porra ',
                        children: [
                          TextSpan(
                            text: 'DAM',
                            style: TextStyle(color: AppColores.verde),
                          ),
                        ],
                      ),
                      style: textos.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Pronostica los partidos de cada jornada y compite '
                      'con tu clase.\n¿Quién acertará más?',
                      style: textos.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _aliasController,
                                validator: _obligatorio,
                                // Al pulsar "hecho" en el teclado también entra.
                                onFieldSubmitted: (_) => _entrar(),
                                decoration: const InputDecoration(
                                  labelText: 'Tu alias',
                                  hintText: 'Escribe tu nombre o alias',
                                  prefixIcon: Icon(Icons.person_outline),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton(
                                  onPressed: _entrar,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                    ),
                                  ),
                                  child: const Text('Entrar en la porra'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
