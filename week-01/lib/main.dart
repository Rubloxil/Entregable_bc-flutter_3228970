import 'services/item_repository.dart';

// ============================================
// Modelador de Dominio en Consola — Proyecto Semana 1
// Dominio: Floristería (arreglos florales)
// ============================================

Future<void> main() async {
  final repository = ItemRepository();

  print('Cargando elementos de tu dominio...');

  final items = await repository.fetchItems();

  if (items.isEmpty) {
    print('No hay arreglos florales disponibles.');
  } else {
    print('Arreglos disponibles en la Floristería:');
    for (final item in items) {
      print(item);
    }
  }

  final existing = await repository.findById('arr_002');
  print(
    '\nBúsqueda con id existente (arr_002): ${existing ?? "no encontrado"}',
  );

  final missing = await repository.findById('arr_999');
  print('Búsqueda con id inexistente (arr_999): ${missing ?? "no encontrado"}');
}
