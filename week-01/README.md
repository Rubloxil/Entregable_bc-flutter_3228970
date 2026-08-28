# Modelador de Dominio en Consola — Semana 01

Proyecto integrador de la Semana 1 del Bootcamp Flutter Zero to Hero.
Programa de línea de comandos en Dart puro (sin Flutter todavía) que integra
null safety, colecciones, funciones, POO con mixins y `Future`/`async`/`await`.

## Dominio asignado: Floristería 🌸

Este proyecto modela **arreglos florales** (entidad `Item`), uno de los
recursos principales del dominio Floristería (junto con flores, pedidos y
eventos, que se irán incorporando en semanas posteriores del bootcamp).

Cada arreglo floral tiene:

- `id`, `name`, `createdAt` — campos comunes de cualquier dominio.
- `price` — precio del arreglo.
- `occasion` — ocasión para la que está pensado (Boda, Cumpleaños,
  Aniversario, Condolencia, etc.).

## Cómo ejecutar

```bash
dart pub get
dart run lib/main.dart
```

## Validar

```bash
dart analyze
dart test
```

O con Docker (entorno oficial del bootcamp):

```bash
docker compose run --rm flutter dart pub get
docker compose run --rm flutter dart analyze
docker compose run --rm flutter dart test
```
