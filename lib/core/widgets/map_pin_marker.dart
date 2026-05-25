import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../../data/models/place.dart';

/// Drop-shaped pin used as the visual for a place on the map.
class MapPinMarker extends StatelessWidget {
  final PlaceCategory category;
  final double comfortScore;
  final bool selected;

  const MapPinMarker({
    super.key,
    required this.category,
    required this.comfortScore,
    this.selected = false,
  });

  Color get _accent {
    switch (category) {
      case PlaceCategory.cr:
        return AppColors.emerald600;
      case PlaceCategory.food:
        return const Color(0xFFF97316);
      case PlaceCategory.coffee:
        return const Color(0xFF92400E);
      case PlaceCategory.dateSpot:
        return const Color(0xFFEC4899);
      case PlaceCategory.gas:
        return const Color(0xFFEAB308);
      case PlaceCategory.parking:
        return const Color(0xFF6366F1);
      case PlaceCategory.convenience:
        return const Color(0xFF06B6D4);
      case PlaceCategory.charging:
        return AppColors.emerald500;
      case PlaceCategory.atm:
        return const Color(0xFF8B5CF6);
      case PlaceCategory.tourist:
        return const Color(0xFFE11D48);
      case PlaceCategory.hiddenGem:
        return const Color(0xFFD946EF);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = selected ? 52.0 : 40.0;
    return SizedBox(
      width: size,
      height: size + 8,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: _accent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: _accent.withValues(alpha: 0.45),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                category.icon,
                color: Colors.white,
                size: selected ? 24 : 18,
              ),
            ),
          ),
          // pin tail
          Positioned(
            bottom: 0,
            child: Transform.rotate(
              angle: 0.785398, // 45°
              child: Container(
                width: 10,
                height: 10,
                color: _accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
