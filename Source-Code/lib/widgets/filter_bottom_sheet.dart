import 'package:material_ui/material_ui.dart';

import '../models/location_filters.dart';
import '../models/search_place.dart';
import '../theme/dog_parks_theme.dart';

/// Modal bottom sheet allowing users to apply or clear DogParksNear filters.
class FilterBottomSheet extends StatefulWidget {
  final LocationFilters initialFilters;

  const FilterBottomSheet({
    super.key,
    required this.initialFilters,
  });

  static Future<LocationFilters?> show(
    BuildContext context, {
    required LocationFilters initialFilters,
  }) {
    return showModalBottomSheet<LocationFilters>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => FilterBottomSheet(initialFilters: initialFilters),
    );
  }

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late bool _fencedOnly;
  late bool _waterAccessOnly;
  late bool _dogFriendlyRulesOnly;
  late double _maxDistanceKm;
  late Set<PlaceCategory> _categories;

  @override
  void initState() {
    super.initState();
    _fencedOnly = widget.initialFilters.fencedOnly;
    _waterAccessOnly = widget.initialFilters.waterAccessOnly;
    _dogFriendlyRulesOnly = widget.initialFilters.dogFriendlyRulesOnly;
    _maxDistanceKm = widget.initialFilters.maxDistanceKm;
    _categories = Set.of(widget.initialFilters.categories);
  }

  void _clearAll() {
    setState(() {
      _fencedOnly = false;
      _waterAccessOnly = false;
      _dogFriendlyRulesOnly = false;
      _maxDistanceKm = 10.0;
      _categories = Set.of(PlaceCategory.values);
    });
  }

  void _toggleCategory(PlaceCategory category, bool selected) {
    setState(() {
      if (selected) {
        _categories.add(category);
      } else if (_categories.length > 1) {
        _categories.remove(category);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          DogParksSpacing.md,
          0,
          DogParksSpacing.md,
          DogParksSpacing.md,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Filter Locations', style: theme.textTheme.titleLarge),
              const SizedBox(height: DogParksSpacing.md),

              Text('Categories', style: theme.textTheme.titleMedium),
              const SizedBox(height: DogParksSpacing.sm),
              Wrap(
                spacing: DogParksSpacing.sm,
                children: [
                  FilterChip(
                    label: const Text('Parks'),
                    selected: _categories.contains(PlaceCategory.park),
                    onSelected: (v) => _toggleCategory(PlaceCategory.park, v),
                  ),
                  FilterChip(
                    label: const Text('Cafes'),
                    selected: _categories.contains(PlaceCategory.cafe),
                    onSelected: (v) => _toggleCategory(PlaceCategory.cafe, v),
                  ),
                  FilterChip(
                    label: const Text('Trails'),
                    selected: _categories.contains(PlaceCategory.trail),
                    onSelected: (v) => _toggleCategory(PlaceCategory.trail, v),
                  ),
                ],
              ),
              const SizedBox(height: DogParksSpacing.md),

              Text('Amenities & Rules', style: theme.textTheme.titleMedium),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Fenced areas'),
                value: _fencedOnly,
                onChanged: (v) => setState(() => _fencedOnly = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Water access'),
                value: _waterAccessOnly,
                onChanged: (v) => setState(() => _waterAccessOnly = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Dog-friendly rules'),
                value: _dogFriendlyRulesOnly,
                onChanged: (v) => setState(() => _dogFriendlyRulesOnly = v),
              ),
              const SizedBox(height: DogParksSpacing.sm),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Max distance', style: theme.textTheme.titleMedium),
                  Text(
                    '${_maxDistanceKm.toStringAsFixed(0)} km',
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
              Slider(
                value: _maxDistanceKm,
                min: 1,
                max: 10,
                divisions: 9,
                label: '${_maxDistanceKm.toStringAsFixed(0)} km',
                onChanged: (v) => setState(() => _maxDistanceKm = v),
              ),
              const SizedBox(height: DogParksSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _clearAll,
                      child: const Text('Clear'),
                    ),
                  ),
                  const SizedBox(width: DogParksSpacing.md),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.of(context).pop(
                          LocationFilters(
                            fencedOnly: _fencedOnly,
                            waterAccessOnly: _waterAccessOnly,
                            dogFriendlyRulesOnly: _dogFriendlyRulesOnly,
                            maxDistanceKm: _maxDistanceKm,
                            categories: Set.of(_categories),
                          ),
                        );
                      },
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
