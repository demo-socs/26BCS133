import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../utils/distance_formatter.dart';
import 'amenity_chip.dart';

/// Reusable card displaying a summary of a [DogPark].
class ParkCard extends StatelessWidget {
  final DogPark park;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;
  final VoidCallback? onTap;

  const ParkCard({
    super.key,
    required this.park,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      park.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                    ),
                    onPressed: onFavoriteToggle,
                  ),
                ],
              ),
              Text(
                '${park.address} • ${DistanceFormatter.formatKm(park.distanceKm)} • ★ ${park.rating.toStringAsFixed(1)}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (park.amenities.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: park.amenities
                      .map((amenity) => AmenityChip(label: amenity))
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
