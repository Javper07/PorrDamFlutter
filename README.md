# Porra DAM

App de pronósticos deportivos entre la clase (sin dinero de por medio), hecha en Flutter
como microproyecto transversal del módulo PMDM (2º DAM).

## Pantallas

| Pantalla | Qué muestra |
|---|---|
| Bienvenida | Alias del jugador y código del grupo para entrar en la porra. |
| Jornada | Partidos de la jornada con un selector de marcador por equipo. |
| Resultados | Resultado oficial frente a tu pronóstico y puntos de cada partido. |
| Clasificación | Ranking de la clase con tu posición resaltada. |
| Perfil | Tus datos y botón para salir. |

## Puntuación

- 8 puntos por acertar el resultado exacto.
- Si no es exacto: +2 por acertar el 1X2 y +2 por cada equipo cuyos goles aciertes.

## Estructura (feature-first)

```
lib/
 ├─ main.dart
 ├─ core/            colores y rutas de recursos
 └─ features/
     ├─ bienvenida/
     ├─ principal/   Scaffold compartido por las 4 pestañas
     ├─ jornada/
     ├─ resultados/
     ├─ clasificacion/
     └─ perfil/
```

## Cómo ejecutarla

```
flutter pub get
flutter run
```

Los datos (partidos, resultados y compañeros) son de ejemplo. La fuente Montserrat
se distribuye bajo licencia SIL Open Font License (ver `assets/fonts/OFL.txt`).
