/// Category for searchable dog-friendly locations.
enum PlaceCategory { park, cafe, trail }

/// Unified searchable place model for parks, pet-friendly cafes, and trails.
class SearchPlace {
  final String id;
  final String name;
  final String location;
  final PlaceCategory category;
  final double distanceKm;
  final double rating;
  final List<String> amenities;
  final String description;

  const SearchPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.distanceKm,
    required this.rating,
    this.amenities = const [],
    this.description = '',
  });

  String get categoryLabel => switch (category) {
        PlaceCategory.park => 'Dog Park',
        PlaceCategory.cafe => 'Cafe',
        PlaceCategory.trail => 'Trail',
      };
}
