import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/item.dart';

part 'items_provider.g.dart';

// ============================================
// PROVIDER: ItemsNotifier
// Simula la carga de arreglos florales de la Floristería (fuente async).
// ============================================
@riverpod
class ItemsNotifier extends _$ItemsNotifier {
  @override
  Future<List<Item>> build() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const [
      Item(
        id: '1',
        name: 'Ramo de Rosas Rojas',
        description: '12 rosas rojas frescas con follaje y papel kraft.',
        price: 45.0,
        occasion: 'Aniversario',
      ),
      Item(
        id: '2',
        name: 'Arreglo de Girasoles',
        description: 'Girasoles en base de cerámica, ideal para alegrar el día.',
        price: 38.5,
        occasion: 'Cumpleaños',
      ),
      Item(
        id: '3',
        name: 'Corona Fúnebre Blanca',
        description: 'Corona de lirios y crisantemos blancos con cinta personalizada.',
        price: 90.0,
        occasion: 'Condolencia',
      ),
      Item(
        id: '4',
        name: 'Centro de Mesa Boda',
        description: 'Centro de mesa con peonías y eucalipto para recepción de boda.',
        price: 120.0,
        occasion: 'Boda',
      ),
    ];
  }
}

/// Busca un elemento por id dentro de una lista ya cargada. Retorna `null`
/// si no existe.
Item? findItemById(List<Item> items, String id) {
  for (final item in items) {
    if (item.id == id) return item;
  }
  return null;
}
