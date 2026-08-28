import '../mixins/identifiable.dart';
import '../mixins/timestamped.dart';

// ============================================
// MODEL: Item
// Entidad principal del dominio Floristería: un Arreglo Floral.
// ============================================

class Item with Identifiable, Timestamped {
  @override
  final String id;
  final String name;
  @override
  final DateTime createdAt;

  // Propiedades propias del dominio Floristería.
  final double price;
  final String occasion; // ej: Boda, Cumpleaños, Condolencia, Aniversario

  const Item({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.price,
    required this.occasion,
  });

  @override
  String toString() =>
      '#$shortId $name (\$${price.toStringAsFixed(2)}) - $occasion';
}
