import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Alias del jugador, compartido por toda la app (Actividad 2.1).
class AliasNotifier extends Notifier<String> {
  @override
  String build() => ''; // sin alias hasta que pase por la bienvenida

  void cambiar(String alias) {
    state = alias.trim();
  }
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(
  AliasNotifier.new,
);
