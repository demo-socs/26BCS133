import 'package:material_ui/material_ui.dart';

import '../models/dog_park.dart';
import '../services/park_service.dart';
import '../theme/dog_parks_theme.dart';
import '../widgets/park_card.dart';

/// Responsive home screen for DogParksNear with branding, search,
/// quick navigation, nearby parks, recommended cafes, and popular trails.
class HomeScreen extends StatefulWidget {
  final VoidCallback? onExplore;
  final VoidCallback? onFavorites;
  final VoidCallback? onProfile;

  const HomeScreen({
    super.key,
    this.onExplore,
    this.onFavorites,
    this.onProfile,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ParkService _parkService = ParkService();
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteIds = {'park_1'};
  String _query = '';

  static const List<({String name, String area, String rating, String tag})>
      _cafes = [
    (
      name: 'Bark & Brew Cafe',
      area: '0.8 km • Patio seating',
      rating: '4.9',
      tag: 'Water bowls',
    ),
    (
      name: 'Greenleaf Coffee House',
      area: '1.4 km • Garden deck',
      rating: '4.7',
      tag: 'Pup cups',
    ),
    (
      name: 'Paws & Pastries',
      area: '2.1 km • Shaded courtyard',
      rating: '4.8',
      tag: 'Dog treats',
    ),
  ];

  static const List<({String name, String distance, String difficulty})>
      _trails = [
    (
      name: 'Pinecrest Loop Trail',
      distance: '3.2 km • Shaded forest',
      difficulty: 'Easy',
    ),
    (
      name: 'Meadow Creek Path',
      distance: '4.8 km • River views',
      difficulty: 'Moderate',
    ),
    (
      name: 'Sunset Hill Walk',
      distance: '2.4 km • Paved track',
      difficulty: 'Easy',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DogPark> get _filteredParks {
    final parks = _parkService.getNearbyParks();
    if (_query.isEmpty) return parks;
    final lower = _query.toLowerCase();
    return parks
        .where((p) =>
            p.name.toLowerCase().contains(lower) ||
            p.address.toLowerCase().contains(lower) ||
            p.amenities.any((a) => a.toLowerCase().contains(lower)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final parks = _filteredParks;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 700;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      DogParksSpacing.md,
                      DogParksSpacing.md,
                      DogParksSpacing.md,
                      DogParksSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Branding header
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                borderRadius:
                                    BorderRadius.circular(DogParksRadius.md),
                              ),
                              child: Icon(
                                Icons.pets,
                                color: scheme.onPrimary,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: DogParksSpacing.sm + 4),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'DogParksNear',
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  Text(
                                    'Find green parks, cafes & trails',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: widget.onProfile,
                              icon: const Icon(Icons.person_outline),
                              tooltip: 'Profile',
                            ),
                          ],
                        ),
                        const SizedBox(height: DogParksSpacing.md),

                        // Search bar
                        TextField(
                          controller: _searchController,
                          onChanged: (value) =>
                              setState(() => _query = value.trim()),
                          decoration: InputDecoration(
                            hintText: 'Search dog parks, amenities, or areas',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _query.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() => _query = '');
                                    },
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(height: DogParksSpacing.md),

                        // Quick navigation
                        Wrap(
                          spacing: DogParksSpacing.sm,
                          runSpacing: DogParksSpacing.sm,
                          children: [
                            _QuickNavChip(
                              icon: Icons.park_outlined,
                              label: 'Parks',
                              onTap: widget.onExplore,
                            ),
                            _QuickNavChip(
                              icon: Icons.local_cafe_outlined,
                              label: 'Cafes',
                              onTap: widget.onExplore,
                            ),
                            _QuickNavChip(
                              icon: Icons.terrain_outlined,
                              label: 'Trails',
                              onTap: widget.onExplore,
                            ),
                            _QuickNavChip(
                              icon: Icons.favorite_outline,
                              label: 'Favorites',
                              onTap: widget.onFavorites,
                            ),
                          ],
                        ),
                        const SizedBox(height: DogParksSpacing.lg),

                        // Nearby Dog Parks section header
                        _SectionHeader(
                          title: 'Nearby Dog Parks',
                          actionLabel: 'See all',
                          onAction: widget.onExplore,
                        ),
                      ],
                    ),
                  ),
                ),

                // Nearby Dog Parks list or responsive grid
                if (parks.isEmpty)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(DogParksSpacing.lg),
                      child: Center(
                        child: Text('No dog parks match your search.'),
                      ),
                    ),
                  )
                else if (isWide)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DogParksSpacing.sm,
                    ),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 156,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final park = parks[index];
                          return ParkCard(
                            park: park,
                            isFavorite: _favoriteIds.contains(park.id),
                            onFavoriteToggle: () => _toggleFavorite(park.id),
                            onTap: widget.onExplore,
                          );
                        },
                        childCount: parks.length,
                      ),
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final park = parks[index];
                        return ParkCard(
                          park: park,
                          isFavorite: _favoriteIds.contains(park.id),
                          onFavoriteToggle: () => _toggleFavorite(park.id),
                          onTap: widget.onExplore,
                        );
                      },
                      childCount: parks.length,
                    ),
                  ),

                // Recommended Cafes section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      DogParksSpacing.md,
                      DogParksSpacing.lg,
                      DogParksSpacing.md,
                      DogParksSpacing.sm,
                    ),
                    child: _SectionHeader(
                      title: 'Recommended Cafes',
                      actionLabel: 'Explore',
                      onAction: widget.onExplore,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 126,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: DogParksSpacing.md,
                      ),
                      itemCount: _cafes.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: DogParksSpacing.sm + 4),
                      itemBuilder: (context, index) {
                        final cafe = _cafes[index];
                        return SizedBox(
                          width: 220,
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(DogParksSpacing.md),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.local_cafe, size: 18),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          cafe.name,
                                          style: theme.textTheme.titleMedium,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    cafe.area,
                                    style: theme.textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        cafe.tag,
                                        style: theme.textTheme.labelLarge
                                            ?.copyWith(color: scheme.primary),
                                      ),
                                      Text(
                                        '★ ${cafe.rating}',
                                        style: theme.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Popular Trails section
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      DogParksSpacing.md,
                      DogParksSpacing.lg,
                      DogParksSpacing.md,
                      DogParksSpacing.sm,
                    ),
                    child: _SectionHeader(
                      title: 'Popular Trails',
                      actionLabel: 'View all',
                      onAction: widget.onExplore,
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final trail = _trails[index];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.terrain),
                          ),
                          title: Text(trail.name),
                          subtitle: Text(trail.distance),
                          trailing: Chip(label: Text(trail.difficulty)),
                          onTap: widget.onExplore,
                        ),
                      );
                    },
                    childCount: _trails.length,
                  ),
                ),

                const SliverToBoxAdapter(
                  child: SizedBox(height: DogParksSpacing.lg),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        TextButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    );
  }
}

class _QuickNavChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _QuickNavChip({
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onTap,
    );
  }
}
