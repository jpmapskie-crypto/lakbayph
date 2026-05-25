import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Animated breathing orb used in nav center + AI chat header.
class AiOrb extends StatefulWidget {
  final double size;
  final bool active;
  const AiOrb({super.key, this.size = 48, this.active = true});

  @override
  State<AiOrb> createState() => _AiOrbState();
}

class _AiOrbState extends State<AiOrb> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = _c.value;
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.emerald500, AppColors.sky500],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.emerald500
                    .withValues(alpha: widget.active ? 0.35 + 0.15 * t : 0.2),
                blurRadius: 20 + 10 * t,
                spreadRadius: 1 + 2 * t,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: widget.size * 0.32,
              height: widget.size * 0.32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ),
        );
      },
    );
  }
}
