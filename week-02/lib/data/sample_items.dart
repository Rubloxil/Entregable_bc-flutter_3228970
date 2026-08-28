import '../models/item.dart';

// ============================================
// DATA: sampleItems
// Arreglos florales de ejemplo del dominio Floristería.
// ============================================
const List<Item> sampleItems = [
  Item(
    id: 'arr_001',
    name: 'Ramo de Rosas Rojas',
    description: '12 rosas rojas frescas con follaje y papel kraft.',
    price: 45.0,
    occasion: 'Aniversario',
  ),
  Item(
    id: 'arr_002',
    name: 'Arreglo de Girasoles',
    description: 'Girasoles en base de cerámica, ideal para alegrar el día.',
    price: 38.5,
    occasion: 'Cumpleaños',
  ),
  Item(
    id: 'arr_003',
    name: 'Corona Fúnebre Blanca',
    description: 'Corona de lirios y crisantemos blancos con cinta personalizada.',
    price: 90.0,
    occasion: 'Condolencia',
  ),
  Item(
    id: 'arr_004',
    name: 'Centro de Mesa Boda',
    description: 'Centro de mesa con peonías y eucalipto para recepción de boda.',
    price: 120.0,
    occasion: 'Boda',
  ),
];
