import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  const Product({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.disponible,
    required this.imagenUrl,
    required this.categoria,
    required this.vitola,
    required this.pais,
    required this.marca,
    required this.orden,
  });

  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final bool disponible;
  final String imagenUrl;
  final String categoria;
  final String vitola;
  final String pais;
  final String marca;
  final int orden;

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      nombre: data['nombre'] as String? ?? '',
      descripcion: data['descripcion'] as String? ?? '',
      precio: (data['precio'] as num?)?.toDouble() ?? 0.0,
      disponible: data['disponible'] as bool? ?? false,
      imagenUrl: data['imagenUrl'] as String? ?? '',
      categoria: data['categoria'] as String? ?? '',
      vitola: data['vitola'] as String? ?? '',
      pais: data['pais'] as String? ?? '',
      marca: data['marca'] as String? ?? '',
      orden: (data['orden'] as num?)?.toInt() ?? 0,
    );
  }

  String get precioFormateado => '\$${precio.toStringAsFixed(2)}';
}
