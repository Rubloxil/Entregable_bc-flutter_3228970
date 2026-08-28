// ============================================
// MODEL: Item
// Entidad principal del dominio Floristería: un Arreglo Floral.
// ============================================

class Item {
  final String id;
  final String name;
  final String description;

  // Propiedades propias del dominio Floristería.
  final double price;
  final String occasion; // ej: Boda, Cumpleaños, Condolencia, Aniversario

  const Item({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.occasion,
  });
}
