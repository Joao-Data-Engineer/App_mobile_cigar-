import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../constants/app_constants.dart';

class AvailabilityBadge extends StatelessWidget {
  const AvailabilityBadge({
    super.key,
    required this.isAvailable,
    this.large = false,
  });

  final bool isAvailable;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final color =
        isAvailable ? AppTheme.availableColor : AppTheme.soldOutColor;
    final label =
        isAvailable ? AppConstants.disponible : AppConstants.agotado;
    final icon = isAvailable ? Icons.check_circle_outline : Icons.remove_circle_outline;
    final fontSize = large ? 14.0 : 11.0;
    final iconSize = large ? 16.0 : 13.0;
    final padding = large
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 6)
        : const EdgeInsets.symmetric(horizontal: 8, vertical: 4);

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.6), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: iconSize, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
