import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/category_chip.dart';
import '../../core/services/directions_service.dart';
import '../../core/services/location_service.dart';
import '../../core/state/places_store.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../core/widgets/map_pin_marker.dart';
import '../../core/widgets/place_thumbnail.dart';
import '../../data/models/place.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  PlaceCategory? _selectedFilter;
  Place? _selectedPlace;
  final Completer<GoogleMapController> _mapController = Completer();

  @override
  Widget build(BuildContext context) {
    final store = context.watch<PlacesStore>();
    final visible = _selectedFilter == null
        ? store.all
        : store.byCategory(_selectedFilter!);
    return Scaffold(
      body: Stack(
        children: [
          // Map
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(14.6091, 121.0223),
              zoom: 12.5,
            ),
            onMapCreated: (controller) => _mapController.complete(controller),
            markers: visible
                .map(
                  (p) => Marker(
                    markerId: MarkerId(p.id),
                    position: p.location,
                    onTap: () => setState(() => _selectedPlace = p),
                  ),
                )
                .toSet(),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            compassEnabled: false,
          ),
          // Top search + filters
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                0,
              ),
              child: Column(
                children: [
                  _FloatingSearchBar(),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        CategoryChip(
                          icon: LucideIcons.layers,
                          label: 'All',
                          selected: _selectedFilter == null,
                          onTap: () => setState(() => _selectedFilter = null),
                        ),
                        const SizedBox(width: 6),
                        for (final c in PlaceCategory.values) ...[
                          CategoryChip(
                            icon: c.icon,
                            label: c.label,
                            selected: _selectedFilter == c,
                            onTap: () =>
                                setState(() => _selectedFilter = c),
                          ),
                          const SizedBox(width: 6),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // My location FAB
          Positioned(
            right: AppSpacing.lg,
            bottom: 200,
            child: _FabCircle(
              icon: LucideIcons.locate,
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                messenger.showSnackBar(const SnackBar(
                  content: Text('Getting your location...'),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ));
                final pos =
                    await LocationService.instance.getCurrent(forceRefresh: true);
                if (!context.mounted) return;
                messenger.hideCurrentSnackBar();
                if (pos != null) {
                  final controller = await _mapController.future;
                  controller.animateCamera(
                    CameraUpdate.newCameraPosition(
                      CameraPosition(target: pos, zoom: 16),
                    ),
                  );
                } else {
                  final reason = await LocationService.instance.getDenialReason();
                  if (!context.mounted) return;
                  messenger.showSnackBar(SnackBar(
                    content: Text(reason ?? 'Could not get your location'),
                    backgroundColor: AppColors.warning,
                    behavior: SnackBarBehavior.floating,
                  ));
                }
              },
            ),
          ),
          Positioned(
            right: AppSpacing.lg,
            bottom: 256,
            child: _FabCircle(icon: LucideIcons.layers, onTap: () {}),
          ),
          // Bottom peek card
          if (_selectedPlace != null)
            Positioned(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: 110,
              child: _PlacePeekCard(
                place: _selectedPlace!,
                onClose: () => setState(() => _selectedPlace = null),
                onOpen: () => context.push('/place/${_selectedPlace!.id}'),
                onDirections: () => _launchDirectionsToPlace(
                  context,
                  _selectedPlace!,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> _launchDirectionsToPlace(BuildContext context, Place place) async {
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

class _FloatingSearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        border: Border.all(color: lk.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(LucideIcons.search, color: lk.textSecondary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search places, CRs, gas...',
              style: TextStyle(color: lk.textSecondary, fontSize: 15),
            ),
          ),
          Icon(LucideIcons.slidersHorizontal, size: 20, color: lk.textSecondary),
        ],
      ),
    );
  }
}

class _FabCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _FabCircle({required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: BoxShape.circle,
          border: Border.all(color: lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}

class _PlacePeekCard extends StatelessWidget {
  final Place place;
  final VoidCallback onClose;
  final VoidCallback onOpen;
  final VoidCallback onDirections;
  const _PlacePeekCard({
    required this.place,
    required this.onClose,
    required this.onOpen,
    required this.onDirections,
  });

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onOpen,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            PlaceThumbnail(place: place, size: 56, emojiSize: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          place.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      GestureDetector(
                        onTap: onClose,
                        child: Icon(LucideIcons.x,
                            size: 18, color: lk.textSecondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${(place.distanceMeters / 1000).toStringAsFixed(1)} km · ${place.openHours}',
                    style:
                        TextStyle(fontSize: 12, color: lk.textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ComfortScorePill(score: place.comfortScore),
                      const Spacer(),
                      GestureDetector(
                        onTap: onDirections,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: AppColors.brandGradient,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(LucideIcons.navigation,
                                  size: 12, color: Colors.white),
                              SizedBox(width: 4),
                              Text(
                                'Directions',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
