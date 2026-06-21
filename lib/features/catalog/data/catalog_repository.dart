import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/constants/app_constants.dart';
import 'product_model.dart';

class CatalogRepository {
  CatalogRepository(this._firestore);

  final FirebaseFirestore _firestore;

  // Stream en tiempo real — Firestore empuja actualizaciones automáticamente
  // cuando isAvailable cambia en la consola de Firebase
  Stream<List<Product>> watchProducts() {
    return _firestore
        .collection(AppConstants.productsCollection)
        .orderBy('orden')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(Product.fromFirestore)
              .toList(),
        );
  }

  // Búsqueda local en el stream (más eficiente que múltiples queries en Firestore)
  Stream<List<Product>> watchProductsByCategory(String categoria) {
    return _firestore
        .collection(AppConstants.productsCollection)
        .where('categoria', isEqualTo: categoria)
        .orderBy('orden')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(Product.fromFirestore)
              .toList(),
        );
  }
}
