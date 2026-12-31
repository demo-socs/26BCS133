import 'search_place.dart';

/// Filter criteria for narrowing dog parks, cafes, and trails.
class LocationFilters {
  final bool fencedOnly;
  final bool waterAccessOnly;
  final bool dogFriendlyRulesOnly;
  final double maxDistanceKm;
  final Set<PlaceCategory> categories;

  const LocationFilters({
    this.fencedOnly = false,
    this.waterAccessOnly = false,
    this.dogFriendlyRulesOnly = false,
    this.maxDistanceKm = 10.0,
    this.categories = const {
      PlaceCategory.park,
      PlaceCategory.cafe,
      PlaceCategory.trail,
    },
  });

  bool get hasActiveFilters =>
      fencedOnly ||
      waterAccessOnly ||
      dogFriendlyRulesOnly ||
      maxDistanceKm < 10.0 ||
      categories.length != PlaceCategory.values.length;

  LocationFilters copyWith({
    bool? fencedOnly,
    bool? waterAccessOnly,
    bool? dogFriendlyRulesOnly,
    double? maxDistanceKm,
    Set<PlaceCategory>? categories,
  }) {
    return LocationFilters(
      fencedOnly: fencedOnly ?? this.fencedOnly,
      waterAccessOnly: waterAccessOnly ?? this.waterAccessOnly,
      dogFriendlyRulesOnly: dogFriendlyRulesOnly ?? this.dogFriendlyRulesOnly,
      maxDistanceKm: maxDistanceKm ?? this.maxDistanceKm,
      categories: categories ?? this.categories,
    );
  }

  /// Returns whether a [SearchPlace] satisfies these filters.
  bool matches(SearchPlace place) {
    if (!categories.contains(place.category)) return false;
    if (place.distanceKm > maxDistanceKm) return false;

    final lowerAmenities =
        place.amenities.map((a) => a.toLowerCase()).toList();
    if (fencedOnly && !lowerAmenities.any((a) => a.contains('fenced'))) {
      return false;
    }
    if (waterAccessOnly && !lowerAmenities.any((a) => a.contains('water'))) {
      return false;
    }
    if (dogFriendlyRulesOnly &&
        !lowerAmenities.any(
          (a) =>
              a.contains('small dog') ||
              a.contains('patio') ||
              a.contains('easy') ||
              a.contains('dog'),
        )) {
      return false;
    }
    return true;
  }

  static const LocationFilters empty = LocationFilters();
}
