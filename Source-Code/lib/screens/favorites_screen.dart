import 'package:material_ui/material_ui.dart';

import '../models/search_place.dart';
import '../services/search_service.dart';
import '../services/storage_service.dart';
import '../theme/dog_parks_theme.dart';
import '../utils/distance_formatter.dart';
import '../widgets/amenity_chip.dart';

/// Displays locally persisted favorite dog parks, cafes, and trails.
/// Allows users to add and remove favorites with SharedPreferences storage.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final StorageService _storageService = StorageService();
  final SearchService _searchService = SearchService();
  Set<String> _favoriteIds = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final ids = await _storageService.loadFavoriteIds();
    if (!mounted) return;
    setState(() {
      _favoriteIds = ids;
      _isLoading = false;
    });
  }

  Future<void> _toggleFavorite(String id) async {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
    await _storageService.saveFavoriteIds(_favoriteIds);
  }

  IconData _iconFor(PlaceCategory category) => switch (category) {
        PlaceCategory.park => Icons.park,
        PlaceCategory.cafe => Icons.local_cafe,
        PlaceCategory.trail => Icons.terrain,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final allPlaces = _searchService.search();
    final favorites =
        allPlaces.where((p) => _favoriteIds.contains(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : favorites.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(DogParksSpacing.lg),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.favorite_border, size: 56),
                        const SizedBox(height: DogParksSpacing.md),
                        Text(
                          'No favorite locations yet',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: DogParksSpacing.xs),
                        Text(
                          'Tap the heart icon on any park, cafe, or trail to save it here.',
                          style: theme.textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    vertical: DogParksSpacing.sm,
                  ),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final place = favorites[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(DogParksSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  child: Icon(_iconFor(place.category)),
                                ),
                                const SizedBox(width: DogParksSpacing.sm + 4),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        place.name,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      Text(
                                        '${place.categoryLabel} • ${DistanceFormatter.formatKm(place.distanceKm)} • ★ ${place.rating.toStringAsFixed(1)}',
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.favorite),
                                  color: theme.colorScheme.error,
                                  tooltip: 'Remove from favorites',
                                  onPressed: () => _toggleFavorite(place.id),
                                ),
                              ],
                            ),
                            if (place.amenities.isNotEmpty) ...[
                              const SizedBox(height: DogParksSpacing.sm),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: place.amenities
                                    .map((a) => AmenityChip(label: a))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
