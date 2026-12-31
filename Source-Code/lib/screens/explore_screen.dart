import 'package:material_ui/material_ui.dart';

import '../theme/dog_parks_theme.dart';
import '../utils/distance_formatter.dart';
import '../widgets/amenity_chip.dart';

enum _PlaceCategory { park, cafe, trail }

enum _LocationPermissionState { checking, granted, denied, serviceDisabled }

class _MapPlace {
  final String id;
  final String name;
  final _PlaceCategory category;
  final String address;
  final double distanceKm;
  final double rating;
  final Offset mapPosition; // normalized 0..1 coordinates on the map canvas
  final List<String> amenities;
  final String description;

  const _MapPlace({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.distanceKm,
    required this.rating,
    required this.mapPosition,
    required this.amenities,
    required this.description,
  });
}

/// Interactive offline-first map screen displaying dog-friendly parks,
/// cafes, and trails with selectable markers, category filters, details sheet,
/// and graceful location permission handling.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const List<_MapPlace> _places = [
    _MapPlace(
      id: 'park_1',
      name: 'Sunny Paws Park',
      category: _PlaceCategory.park,
      address: '120 Greenview Ave',
      distanceKm: 1.2,
      rating: 4.8,
      mapPosition: Offset(0.32, 0.36),
      amenities: ['Fenced', 'Water Fountain', 'Small Dog Area', 'Shade'],
      description:
          'Spacious double-gated dog park with shaded benches and agility obstacles.',
    ),
    _MapPlace(
      id: 'park_2',
      name: 'Oak Ridge Bark Run',
      category: _PlaceCategory.park,
      address: '45 Oak Ridge Rd',
      distanceKm: 2.5,
      rating: 4.5,
      mapPosition: Offset(0.68, 0.28),
      amenities: ['Fenced', 'Water Fountain', 'Shade'],
      description:
          'Tree-lined off-leash run with gravel paths and free parking.',
    ),
    _MapPlace(
      id: 'cafe_1',
      name: 'Bark & Brew Cafe',
      category: _PlaceCategory.cafe,
      address: '14 Maple Street',
      distanceKm: 0.8,
      rating: 4.9,
      mapPosition: Offset(0.46, 0.54),
      amenities: ['Patio Seating', 'Water Bowls', 'Pup Cups'],
      description:
          'Cozy dog-friendly cafe with a shaded outdoor patio and fresh water bowls.',
    ),
    _MapPlace(
      id: 'cafe_2',
      name: 'Greenleaf Coffee House',
      category: _PlaceCategory.cafe,
      address: '72 Parkside Ln',
      distanceKm: 1.4,
      rating: 4.7,
      mapPosition: Offset(0.74, 0.62),
      amenities: ['Garden Deck', 'Dog Treats'],
      description:
          'Artisan coffee shop welcoming dogs on its fenced garden deck.',
    ),
    _MapPlace(
      id: 'trail_1',
      name: 'Pinecrest Loop Trail',
      category: _PlaceCategory.trail,
      address: 'North Forest Entry',
      distanceKm: 3.2,
      rating: 4.8,
      mapPosition: Offset(0.22, 0.72),
      amenities: ['Easy', 'Shaded', 'Trailhead Parking'],
      description:
          'Gentle 3.2 km shaded forest loop ideal for leashed morning walks.',
    ),
    _MapPlace(
      id: 'trail_2',
      name: 'Meadow Creek Path',
      category: _PlaceCategory.trail,
      address: '88 Riverside Blvd',
      distanceKm: 4.8,
      rating: 4.6,
      mapPosition: Offset(0.58, 0.78),
      amenities: ['Moderate', 'River Views', 'Benches'],
      description:
          'Scenic riverside walking path with grassy rest stops along the creek.',
    ),
  ];

  final TransformationController _transformController =
      TransformationController();
  _PlaceCategory? _selectedFilter;
  _MapPlace? _selectedPlace = _places.first;
  _LocationPermissionState _permissionState = _LocationPermissionState.denied;

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  List<_MapPlace> get _visiblePlaces {
    if (_selectedFilter == null) return _places;
    return _places.where((p) => p.category == _selectedFilter).toList();
  }

  IconData _iconForCategory(_PlaceCategory category) {
    return switch (category) {
      _PlaceCategory.park => Icons.park,
      _PlaceCategory.cafe => Icons.local_cafe,
      _PlaceCategory.trail => Icons.terrain,
    };
  }

  Color _colorForCategory(_PlaceCategory category, ColorScheme scheme) {
    return switch (category) {
      _PlaceCategory.park => scheme.primary,
      _PlaceCategory.cafe => DogParksTheme.accentBark,
      _PlaceCategory.trail => DogParksTheme.secondarySage,
    };
  }

  String _labelForCategory(_PlaceCategory category) {
    return switch (category) {
      _PlaceCategory.park => 'Dog Park',
      _PlaceCategory.cafe => 'Cafe',
      _PlaceCategory.trail => 'Trail',
    };
  }

  Future<void> _requestLocationPermission() async {
    setState(() => _permissionState = _LocationPermissionState.checking);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _permissionState = _LocationPermissionState.granted);
  }

  void _resetZoom() {
    _transformController.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final visible = _visiblePlaces;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Map'),
        actions: [
          IconButton(
            onPressed: _resetZoom,
            icon: const Icon(Icons.my_location),
            tooltip: 'Center map',
          ),
        ],
      ),
      body: Column(
        children: [
          // Location permission banner
          if (_permissionState != _LocationPermissionState.granted)
            _PermissionBanner(
              state: _permissionState,
              onRetry: _requestLocationPermission,
            ),

          // Category filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: DogParksSpacing.md,
              vertical: DogParksSpacing.sm,
            ),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedFilter == null,
                  onSelected: (_) => setState(() => _selectedFilter = null),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  avatar: const Icon(Icons.park_outlined, size: 16),
                  label: const Text('Parks'),
                  selected: _selectedFilter == _PlaceCategory.park,
                  onSelected: (_) =>
                      setState(() => _selectedFilter = _PlaceCategory.park),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  avatar: const Icon(Icons.local_cafe_outlined, size: 16),
                  label: const Text('Cafes'),
                  selected: _selectedFilter == _PlaceCategory.cafe,
                  onSelected: (_) =>
                      setState(() => _selectedFilter = _PlaceCategory.cafe),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  avatar: const Icon(Icons.terrain_outlined, size: 16),
                  label: const Text('Trails'),
                  selected: _selectedFilter == _PlaceCategory.trail,
                  onSelected: (_) =>
                      setState(() => _selectedFilter = _PlaceCategory.trail),
                ),
              ],
            ),
          ),

          // Interactive map area
          Expanded(
            child: Stack(
              children: [
                InteractiveViewer(
                  transformationController: _transformController,
                  minScale: 0.9,
                  maxScale: 3.0,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final height = constraints.maxHeight;

                      return Container(
                        width: width,
                        height: height,
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerLowest,
                        ),
                        child: CustomPaint(
                          painter: _ParkMapPainter(scheme: scheme),
                          child: Stack(
                            children: [
                              // Simulated user location dot when permission granted
                              if (_permissionState ==
                                  _LocationPermissionState.granted)
                                Positioned(
                                  left: width * 0.5 - 10,
                                  top: height * 0.48 - 10,
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 3,
                                      ),
                                    ),
                                  ),
                                ),

                              // Place markers
                              for (final place in visible)
                                Positioned(
                                  left: width * place.mapPosition.dx - 20,
                                  top: height * place.mapPosition.dy - 40,
                                  child: _MapMarker(
                                    icon: _iconForCategory(place.category),
                                    color: _colorForCategory(
                                      place.category,
                                      scheme,
                                    ),
                                    isSelected: _selectedPlace?.id == place.id,
                                    label: place.name,
                                    onTap: () =>
                                        setState(() => _selectedPlace = place),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Selected place detail card
                if (_selectedPlace != null)
                  Positioned(
                    left: DogParksSpacing.md,
                    right: DogParksSpacing.md,
                    bottom: DogParksSpacing.md,
                    child: _PlaceDetailsCard(
                      place: _selectedPlace!,
                      categoryLabel:
                          _labelForCategory(_selectedPlace!.category),
                      categoryIcon:
                          _iconForCategory(_selectedPlace!.category),
                      accentColor: _colorForCategory(
                        _selectedPlace!.category,
                        scheme,
                      ),
                      onClose: () => setState(() => _selectedPlace = null),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PermissionBanner extends StatelessWidget {
  final _LocationPermissionState state;
  final VoidCallback onRetry;

  const _PermissionBanner({required this.state, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isChecking = state == _LocationPermissionState.checking;
    final message = switch (state) {
      _LocationPermissionState.checking => 'Checking location permission…',
      _LocationPermissionState.serviceDisabled =>
        'Location services are turned off. Showing default area.',
      _LocationPermissionState.denied =>
        'Location permission denied. Enable it to center on your position.',
      _LocationPermissionState.granted => '',
    };

    return Material(
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DogParksSpacing.md,
          vertical: DogParksSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(
              Icons.location_off_outlined,
              color: scheme.onSecondaryContainer,
              size: 20,
            ),
            const SizedBox(width: DogParksSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSecondaryContainer,
                    ),
              ),
            ),
            if (!isChecking)
              TextButton(
                onPressed: onRetry,
                child: const Text('Enable'),
              ),
          ],
        ),
      ),
    );
  }
}

class _MapMarker extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isSelected;
  final String label;
  final VoidCallback onTap;

  const _MapMarker({
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = isSelected ? 46.0 : 38.0;
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: isSelected ? 3.5 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: isSelected ? 10 : 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: isSelected ? 24 : 20),
        ),
      ),
    );
  }
}

class _PlaceDetailsCard extends StatelessWidget {
  final _MapPlace place;
  final String categoryLabel;
  final IconData categoryIcon;
  final Color accentColor;
  final VoidCallback onClose;

  const _PlaceDetailsCard({
    required this.place,
    required this.categoryLabel,
    required this.categoryIcon,
    required this.accentColor,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(DogParksSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: accentColor.withValues(alpha: 0.15),
                  child: Icon(categoryIcon, color: accentColor),
                ),
                const SizedBox(width: DogParksSpacing.sm + 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place.name, style: theme.textTheme.titleMedium),
                      Text(
                        '$categoryLabel • ${DistanceFormatter.formatKm(place.distanceKm)} • ★ ${place.rating.toStringAsFixed(1)}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                  tooltip: 'Close details',
                ),
              ],
            ),
            const SizedBox(height: DogParksSpacing.sm),
            Text(place.description, style: theme.textTheme.bodyMedium),
            const SizedBox(height: DogParksSpacing.sm),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: place.amenities
                  .map((amenity) => AmenityChip(label: amenity))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ParkMapPainter extends CustomPainter {
  final ColorScheme scheme;

  _ParkMapPainter({required this.scheme});

  @override
  void paint(Canvas canvas, Size size) {
    // Base grassy tint
    final bgPaint = Paint()
      ..color = scheme.primaryContainer.withValues(alpha: 0.25);
    canvas.drawRect(Offset.zero & size, bgPaint);

    // Subtle green park zones
    final parkPaint = Paint()
      ..color = scheme.primary.withValues(alpha: 0.12);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.3, size.height * 0.35),
        width: size.width * 0.42,
        height: size.height * 0.28,
      ),
      parkPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.72, size.height * 0.28),
        width: size.width * 0.36,
        height: size.height * 0.22,
      ),
      parkPaint,
    );

    // Stylized creek/trail line
    final trailPaint = Paint()
      ..color = Colors.lightBlue.withValues(alpha: 0.28)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.65,
        size.width * 0.65,
        size.height * 0.82,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.9,
        size.width,
        size.height * 0.72,
      );
    canvas.drawPath(path, trailPaint);

    // Light road grid
    final roadPaint = Paint()
      ..color = scheme.surface.withValues(alpha: 0.75)
      ..strokeWidth = 4;
    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.48, 0),
      Offset(size.width * 0.48, size.height),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ParkMapPainter oldDelegate) =>
      oldDelegate.scheme != scheme;
}
