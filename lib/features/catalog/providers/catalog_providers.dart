import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/catalog_repository.dart';
import '../data/product_model.dart';

final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepository(FirebaseFirestore.instance);
});

// StreamProvider: se actualiza automáticamente cada vez que Firestore cambia
final productListProvider = StreamProvider<List<Product>>((ref) {
  return ref.watch(catalogRepositoryProvider).watchProducts();
});

// Proveedor del filtro de categoría activo (null = todas)
final categoryFilterProvider = StateProvider<String?>((ref) => null);

// Lista filtrada derivada del stream principal
final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final products = ref.watch(productListProvider);
  final filter = ref.watch(categoryFilterProvider);

  return products.whenData((list) {
    if (filter == null) return list;
    return list.where((p) => p.categoria == filter).toList();
  });
});

// Lista de categorías únicas derivada del stream
final categoriesProvider = Provider<AsyncValue<List<String>>>((ref) {
  return ref.watch(productListProvider).whenData(
        (products) => products.map((p) => p.categoria).toSet().toList()
          ..sort(),
      );
});
