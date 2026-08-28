import '../models/item.dart';

// ============================================
// SERVICE: ItemRepository
// Simula una fuente de datos asíncrona (como sería una llamada a una API
// real desde semana 6 con Dio). Por ahora usa Future.delayed para simular
// la latencia de red sin depender de ningún servicio externo.
// ============================================
class ItemRepository {
  /// Obtiene la lista de arreglos florales del dominio.
  Future<List<Item>> fetchItems() {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return <Item>[
        Item(
          id: 'arr_001',
          name: 'Ramo de Rosas Rojas',
          createdAt: DateTime.now(),
          price: 45.0,
          occasion: 'Aniversario',
        ),
        Item(
          id: 'arr_002',
          name: 'Arreglo de Girasoles',
          createdAt: DateTime.now(),
          price: 38.5,
          occasion: 'Cumpleaños',
        ),
        Item(
          id: 'arr_003',
          name: 'Corona Fúnebre Blanca',
          createdAt: DateTime.now(),
          price: 90.0,
          occasion: 'Condolencia',
        ),
        Item(
          id: 'arr_004',
          name: 'Centro de Mesa Boda',
          createdAt: DateTime.now(),
          price: 120.0,
          occasion: 'Boda',
        ),
      ];
    });
  }

  /// Busca un elemento por id. Retorna `null` si no existe (sin lanzar
  /// excepción), practicando null safety.
  Future<Item?> findById(String id) async {
    final items = await fetchItems();
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
