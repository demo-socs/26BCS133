import 'package:material_ui/material_ui.dart';

import '../models/search_place.dart';
import '../theme/dog_parks_theme.dart';
import '../utils/distance_formatter.dart';
import '../widgets/amenity_chip.dart';

/// Detailed location screen displaying photos, address, distance,
/// opening hours, facilities, fencing, water access, dog rules, and directions.
class PlaceDetailScreen extends StatelessWidget {
  final SearchPlace place;
  final String openingHours;
  final String fencedAreaInfo;
  final String waterAccessInfo;
  final List<String> dogRules;
  final VoidCallback? onGetDirections;

  const PlaceDetailScreen({
    super.key,
    required this.place,
    this.openingHours = 'Daily: 6:00 AM – 9:00 PM',
    this.fencedAreaInfo = 'Double-gated secure perimeter with separate small dog zone.',
    this.waterAccessInfo = 'Filtered dog-height drinking fountains available near the entrance.',
    this.dogRules = const [
      'Dogs must remain leashed outside fenced off-leash zones.',
      'Please clean up after your pet using provided waste stations.',
      'All dogs must have current vaccinations.',
      'Supervise dogs at all times and respect other visitors.',
    ],
    this.onGetDirections,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: ListView(
        children: [
          // Photos gallery
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: DogParksSpacing.md,
                vertical: DogParksSpacing.sm,
              ),
              itemCount: 3,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: DogParksSpacing.sm + 4),
              itemBuilder: (context, index) {
                return Container(
                  width: 280,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(
                      alpha: 0.4 + (index * 0.15),
                    ),
                    borderRadius: BorderRadius.circular(DogParksRadius.lg),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        index == 0
                            ? Icons.park
                            : index == 1
                                ? Icons.pets
                                : Icons.terrain,
                        size: 48,
                        color: scheme.primary,
                      ),
                      const SizedBox(height: DogParksSpacing.sm),
                      Text(
                        '${place.name} • Photo ${index + 1}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Header info
          Padding(
            padding: const EdgeInsets.all(DogParksSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        place.name,
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
                    Chip(
                      avatar: const Icon(Icons.star, size: 16),
                      label: Text(place.rating.toStringAsFixed(1)),
                    ),
                  ],
                ),
                const SizedBox(height: DogParksSpacing.xs),
                Text(
                  '${place.categoryLabel} • ${DistanceFormatter.formatKm(place.distanceKm)} away',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (place.description.isNotEmpty) ...[
                  const SizedBox(height: DogParksSpacing.sm),
                  Text(place.description, style: theme.textTheme.bodyMedium),
                ],
              ],
            ),
          ),

          // Address & Opening Hours
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: const Text('Address'),
                  subtitle: Text(place.location),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.schedule_outlined),
                  title: const Text('Opening Hours'),
                  subtitle: Text(openingHours),
                ),
              ],
            ),
          ),

          // Available Facilities
          if (place.amenities.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(DogParksSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Facilities',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: DogParksSpacing.sm),
                    Wrap(
                      spacing: DogParksSpacing.sm,
                      runSpacing: DogParksSpacing.xs,
                      children: place.amenities
                          .map((a) => AmenityChip(label: a))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

          // Fenced Area & Water Access
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.fence_outlined),
                  title: const Text('Fenced Area'),
                  subtitle: Text(fencedAreaInfo),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.water_drop_outlined),
                  title: const Text('Water Access'),
                  subtitle: Text(waterAccessInfo),
                ),
              ],
            ),
          ),

          // Dog Rules
          Card(
            child: Padding(
              padding: const EdgeInsets.all(DogParksSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dog Rules', style: theme.textTheme.titleMedium),
                  const SizedBox(height: DogParksSpacing.sm),
                  for (final rule in dogRules)
                    Padding(
                      padding: const EdgeInsets.only(bottom: DogParksSpacing.xs),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: DogParksSpacing.sm),
                          Expanded(
                            child: Text(rule, style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Directions Button
          Padding(
            padding: const EdgeInsets.all(DogParksSpacing.md),
            child: FilledButton.icon(
              onPressed: onGetDirections ??
                  () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Opening directions to ${place.name}'),
                      ),
                    );
                  },
              icon: const Icon(Icons.directions),
              label: const Text('Get Directions'),
            ),
          ),
          const SizedBox(height: DogParksSpacing.md),
        ],
      ),
    );
  }
}
