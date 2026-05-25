import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/services/directions_service.dart';
import '../../core/state/places_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/models/place.dart';

Future<void> _launchDirections(BuildContext context, Place place) async {
  final messenger = ScaffoldMessenger.of(context);
  messenger.showSnackBar(const SnackBar(
    content: Text('Getting your location...'),
    duration: Duration(seconds: 2),
    behavior: SnackBarBehavior.floating,
  ));
  final result = await DirectionsService.openDirections(
    destination: place.location,
    destinationName: place.name,
  );
  if (!context.mounted) return;
  messenger.hideCurrentSnackBar();
  if (!result.launched) {
    messenger.showSnackBar(SnackBar(
      content: Text(result.errorMessage ?? 'Could not open Google Maps'),
      backgroundColor: AppColors.danger,
      behavior: SnackBarBehavior.floating,
    ));
  } else if (!result.usedCurrentLocation) {
    messenger.showSnackBar(const SnackBar(
      content:
          Text('Location denied — using Google Maps\' own geolocation'),
      backgroundColor: AppColors.warning,
      behavior: SnackBarBehavior.floating,
    ));
  }
}

class BusinessDetailScreen extends StatelessWidget {
  final String placeId;
  const BusinessDetailScreen({super.key, required this.placeId});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<PlacesStore>();
    final place = store.findById(placeId);
    final lk = context.lk;

    if (place == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(LucideIcons.arrowLeft),
            onPressed: () => context.pop(),
          ),
        ),
        body: Center(
          child: store.isLoading
              ? const CircularProgressIndicator()
              : const Text('Place not found'),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                stretch: true,
                backgroundColor: Theme.of(context).colorScheme.surface,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: _RoundIconBtn(
                    icon: LucideIcons.arrowLeft,
                    onTap: () => context.pop(),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: _RoundIconBtn(
                      icon: LucideIcons.bookmark,
                      onTap: () {},
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: _RoundIconBtn(
                      icon: LucideIcons.share2,
                      onTap: () {},
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.emerald600, AppColors.sky500],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        place.coverEmoji,
                        style: const TextStyle(fontSize: 120),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH,
                  AppSpacing.lg,
                  AppSpacing.screenH,
                  140,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Title block
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(place.category.icon,
                                      size: 16,
                                      color: AppColors.emerald600),
                                  const SizedBox(width: 6),
                                  Text(
                                    place.category.label.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.2,
                                      color: AppColors.emerald600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                place.name,
                                style:
                                    Theme.of(context).textTheme.displayMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${(place.distanceMeters / 1000).toStringAsFixed(1)} km · ${place.openHours}',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: lk.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        ComfortScorePill(score: place.comfortScore, large: true),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    // Quick actions
                    Row(
                      children: [
                        _QuickAction(
                          icon: LucideIcons.navigation,
                          label: 'Directions',
                          onTap: () => _launchDirections(context, place),
                        ),
                        const SizedBox(width: 10),
                        const _QuickAction(
                            icon: LucideIcons.phone, label: 'Call'),
                        const SizedBox(width: 10),
                        const _QuickAction(
                            icon: LucideIcons.share2, label: 'Share'),
                        const SizedBox(width: 10),
                        const _QuickAction(
                            icon: LucideIcons.bookmark, label: 'Save'),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    // Tags
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: place.tags
                          .map((t) => Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.emerald100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  t,
                                  style: const TextStyle(
                                    color: AppColors.emerald600,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    // Comfort breakdown
                    Text('Comfort Score breakdown',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.md),
                    _Bar(label: 'Cleanliness', value: place.breakdown.cleanliness),
                    _Bar(label: 'Safety', value: place.breakdown.safety),
                    _Bar(
                        label: 'Accessibility',
                        value: place.breakdown.accessibility),
                    _Bar(label: 'Value', value: place.breakdown.value),
                    const SizedBox(height: AppSpacing.xl),
                    // Info
                    Text('Info', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.md),
                    _InfoRow(
                        icon: LucideIcons.mapPin,
                        label: 'Address',
                        value: place.address),
                    _InfoRow(
                        icon: LucideIcons.clock,
                        label: 'Hours',
                        value: place.openHours),
                    _InfoRow(
                        icon: LucideIcons.users,
                        label: 'Reviews',
                        value: '${place.reviewCount} community reviews'),
                    const SizedBox(height: AppSpacing.xl),
                  ]),
                ),
              ),
            ],
          ),
          // Sticky CTA
          Positioned(
            left: AppSpacing.lg,
            right: AppSpacing.lg,
            bottom: AppSpacing.lg,
            child: GradientButton(
              label: 'Get directions',
              icon: LucideIcons.navigation,
              onPressed: () => _launchDirections(context, place),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIconBtn({required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.32),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _QuickAction({required this.icon, required this.label, this.onTap});
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(color: lk.border),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20, color: AppColors.emerald600),
              const SizedBox(height: 4),
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String label;
  final double value; // 0..10
  const _Bar({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(label,
                style: TextStyle(fontSize: 13, color: lk.textSecondary)),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: lk.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: value / 10,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradient,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 32,
            child: Text(
              value.toStringAsFixed(1),
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: lk.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        color: lk.textSecondary)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
