import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/sample_items.dart';
import '../models/item.dart';
import '../providers/favorites_provider.dart';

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

    final isFavorite = context.watch<FavoritesProvider>().isFavorite(resolvedItem.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(resolvedItem.name),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: isFavorite ? Colors.red : null,
            onPressed: () => context.read<FavoritesProvider>().toggle(resolvedItem.id),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(resolvedItem.description),
      ),
    );
  }
}
