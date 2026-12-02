import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  // ProviderScope: el almacén de todos los providers. Va una vez, por encima de todo.
  runApp(const ProviderScope(child: PorraApp()));
}
