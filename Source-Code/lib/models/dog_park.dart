/// Represents a dog park with its location, rating, and amenities.
class DogPark {
  final String id;
  final String name;
  final String address;
  final double distanceKm;
  final double rating;
  final bool isFenced;
  final bool hasWaterFountain;
  final bool hasSmallDogArea;
  final bool hasShade;
  final List<String> amenities;
  final String description;

  const DogPark({
    required this.id,
    required this.name,
    required this.address,
    required this.distanceKm,
    required this.rating,
    this.isFenced = true,
    this.hasWaterFountain = false,
    this.hasSmallDogArea = false,
    this.hasShade = false,
    this.amenities = const [],
    this.description = '',
  });
}
