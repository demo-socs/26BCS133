import 'package:material_ui/material_ui.dart';

import '../models/search_place.dart';
import '../services/search_service.dart';
import '../theme/dog_parks_theme.dart';
import '../utils/distance_formatter.dart';
import '../widgets/amenity_chip.dart';

/// Search screen for finding dog parks, pet-friendly cafes, and trails
/// by name, location, or category with an empty-results state.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final SearchService _searchService = SearchService();
  final TextEditingController _controller = TextEditingController();
  PlaceCategory? _selectedCategory;
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _controller.clear();
    setState(() {
      _query = '';
      _selectedCategory = null;
    });
  }

  IconData _iconFor(PlaceCategory category) => switch (category) {
        PlaceCategory.park => Icons.park,
        PlaceCategory.cafe => Icons.local_cafe,
        PlaceCategory.trail => Icons.terrain,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final results = _searchService.search(
      query: _query,
      category: _selectedCategory,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              DogParksSpacing.md,
              DogParksSpacing.sm,
              DogParksSpacing.md,
              DogParksSpacing.xs,
            ),
            child: TextField(
              controller: _controller,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search by name, location, or category',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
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
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  label: const Text('Dog Parks'),
                  selected: _selectedCategory == PlaceCategory.park,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = PlaceCategory.park),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  label: const Text('Cafes'),
                  selected: _selectedCategory == PlaceCategory.cafe,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = PlaceCategory.cafe),
                ),
                const SizedBox(width: DogParksSpacing.sm),
                FilterChip(
                  label: const Text('Trails'),
                  selected: _selectedCategory == PlaceCategory.trail,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = PlaceCategory.trail),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DogParksSpacing.md,
              vertical: DogParksSpacing.xs,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${results.length} ${results.length == 1 ? 'result' : 'results'} found',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(DogParksSpacing.lg),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off, size: 56),
                          const SizedBox(height: DogParksSpacing.md),
                          Text(
                            'No matching places found',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: DogParksSpacing.xs),
                          Text(
                            'Try a different name, location, or category.',
                            style: theme.textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: DogParksSpacing.md),
                          OutlinedButton(
                            onPressed: _clearFilters,
                            child: const Text('Clear search'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final place = results[index];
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
                                          '${place.categoryLabel} • ${place.location} • ${DistanceFormatter.formatKm(place.distanceKm)}',
                                          style: theme.textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '★ ${place.rating.toStringAsFixed(1)}',
                                    style: theme.textTheme.labelLarge,
                                  ),
                                ],
                              ),
                              if (place.description.isNotEmpty) ...[
                                const SizedBox(height: DogParksSpacing.sm),
                                Text(
                                  place.description,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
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
          ),
        ],
      ),
    );
  }
}
