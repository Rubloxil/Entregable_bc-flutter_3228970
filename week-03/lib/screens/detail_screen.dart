import 'package:flutter/material.dart';

import '../data/sample_items.dart';
import '../models/item.dart';

// ============================================
// SCREEN: DetailScreen
// ============================================
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.itemId, this.preloadedItem});

  final String itemId;
  final Item? preloadedItem;

  @override
  Widget build(BuildContext context) {
    final Item? resolvedItem = preloadedItem ?? findItemById(itemId);

    if (resolvedItem == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalle')),
        body: const Center(child: Text('Elemento no encontrado')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(resolvedItem.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(resolvedItem.description),
      ),
    );
  }
}
