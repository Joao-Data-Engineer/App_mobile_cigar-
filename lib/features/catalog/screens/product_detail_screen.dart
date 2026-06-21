import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app/theme.dart';
import '../../../core/widgets/availability_badge.dart';
import '../data/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero image con AppBar
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: AppTheme.surfaceColor,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new,
                    size: 18, color: Colors.white),
              ),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  _buildImage(),
                  // Gradiente inferior para legibilidad
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppTheme.dark.scaffoldBackgroundColor
                                .withOpacity(0.8),
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Badge de disponibilidad sobre la imagen
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: AvailabilityBadge(
                      isAvailable: product.disponible,
                      large: true,
                    ),
                  ),
                  // Banner "AGOTADO" si no disponible
                  if (!product.disponible)
                    Center(
                      child: Transform.rotate(
                        angle: -0.15,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 10),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: AppTheme.soldOutColor, width: 3),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'AGOTADO',
                            style: TextStyle(
                              color: AppTheme.soldOutColor,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 6,
                              shadows: [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black.withOpacity(0.7),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Contenido del producto
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Marca
                Text(
                  product.marca.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                  ),
                ),
                const Gap(6),
                // Nombre
                Text(
                  product.nombre,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(12),
                // Precio
                Text(
                  product.precioFormateado,
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(20),
                // Divider
                const Divider(color: Color(0x33C9A227)),
                const Gap(16),
                // Características
                _DetailRow(
                    icon: Icons.flag_outlined,
                    label: 'País de origen',
                    value: product.pais),
                const Gap(12),
                _DetailRow(
                    icon: Icons.straighten_outlined,
                    label: 'Vitola',
                    value: product.vitola),
                const Gap(12),
                _DetailRow(
                    icon: Icons.category_outlined,
                    label: 'Categoría',
                    value: _capitalize(product.categoria)),
                const Gap(20),
                const Divider(color: Color(0x33C9A227)),
                const Gap(16),
                // Descripción
                Text(
                  'Descripción',
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Gap(10),
                Text(
                  product.descripcion.isNotEmpty
                      ? product.descripcion
                      : 'Sin descripción disponible.',
                  style: const TextStyle(
                    color: AppTheme.mutedTextColor,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
                const Gap(40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (product.imagenUrl.isEmpty) {
      return Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(Icons.local_bar_outlined,
              color: AppTheme.primaryColor, size: 80),
        ),
      );
    }
    return CachedNetworkImage(
      imageUrl: product.imagenUrl,
      fit: BoxFit.cover,
      placeholder: (_, __) => Container(color: AppTheme.surfaceColor),
      errorWidget: (_, __, ___) => Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(Icons.local_bar_outlined,
              color: AppTheme.primaryColor, size: 80),
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.primaryColor),
        const Gap(10),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.mutedTextColor,
            fontSize: 13,
          ),
        ),
        const Spacer(),
        Text(
          value.isNotEmpty ? value : '—',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
