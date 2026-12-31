import '../models/search_place.dart';

/// Offline-first search service covering dog parks, pet-friendly cafes, and trails.
class SearchService {
  static const List<SearchPlace> _allPlaces = [
    SearchPlace(
      id: 'park_1',
      name: 'Sunny Paws Park',
      location: '120 Greenview Ave',
      category: PlaceCategory.park,
      distanceKm: 1.2,
      rating: 4.8,
      amenities: ['Fenced', 'Water Fountain', 'Small Dog Area', 'Shade'],
      description:
          'Spacious double-gated dog park with shaded benches and agility obstacles.',
    ),
    SearchPlace(
      id: 'park_2',
      name: 'Oak Ridge Bark Run',
      location: '45 Oak Ridge Rd',
      category: PlaceCategory.park,
      distanceKm: 2.5,
      rating: 4.5,
      amenities: ['Fenced', 'Water Fountain', 'Shade'],
      description:
          'Tree-lined off-leash run with gravel paths and free parking.',
    ),
    SearchPlace(
      id: 'park_3',
      name: 'Riverfront Fetch Field',
      location: '88 Riverside Blvd',
      category: PlaceCategory.park,
      distanceKm: 3.4,
      rating: 4.7,
      amenities: ['Water Fountain', 'Small Dog Area'],
      description:
          'Open grassy field beside the river trail, great for energetic dogs.',
    ),
    SearchPlace(
      id: 'cafe_1',
      name: 'Bark & Brew Cafe',
      location: '14 Maple Street',
      category: PlaceCategory.cafe,
      distanceKm: 0.8,
      rating: 4.9,
      amenities: ['Patio Seating', 'Water Bowls', 'Pup Cups'],
      description:
          'Cozy dog-friendly cafe with a shaded outdoor patio and fresh water bowls.',
    ),
    SearchPlace(
      id: 'cafe_2',
      name: 'Greenleaf Coffee House',
      location: '72 Parkside Ln',
      category: PlaceCategory.cafe,
      distanceKm: 1.4,
      rating: 4.7,
      amenities: ['Garden Deck', 'Dog Treats'],
      description:
          'Artisan coffee shop welcoming dogs on its fenced garden deck.',
    ),
    SearchPlace(
      id: 'trail_1',
      name: 'Pinecrest Loop Trail',
      location: 'North Forest Entry',
      category: PlaceCategory.trail,
      distanceKm: 3.2,
      rating: 4.8,
      amenities: ['Easy', 'Shaded', 'Trailhead Parking'],
      description:
          'Gentle 3.2 km shaded forest loop ideal for leashed morning walks.',
    ),
    SearchPlace(
      id: 'trail_2',
      name: 'Meadow Creek Path',
      location: '88 Riverside Blvd',
      category: PlaceCategory.trail,
      distanceKm: 4.8,
      rating: 4.6,
      amenities: ['Moderate', 'River Views', 'Benches'],
      description:
          'Scenic riverside walking path with grassy rest stops along the creek.',
    ),
  ];

  List<SearchPlace> search({
    String query = '',
    PlaceCategory? category,
  }) {
    final trimmed = query.trim().toLowerCase();
    return _allPlaces.where((place) {
      if (category != null && place.category != category) {
        return false;
      }
      if (trimmed.isEmpty) return true;
      return place.name.toLowerCase().contains(trimmed) ||
          place.location.toLowerCase().contains(trimmed) ||
          place.categoryLabel.toLowerCase().contains(trimmed) ||
          place.amenities.any((a) => a.toLowerCase().contains(trimmed));
    }).toList();
  }
}
