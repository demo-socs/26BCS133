import '../models/dog_park.dart';

/// Provides offline-first dog park data for DogParksNear.
class ParkService {
  List<DogPark> getNearbyParks() {
    return const [
      DogPark(
        id: 'park_1',
        name: 'Sunny Paws Park',
        address: '120 Greenview Ave',
        distanceKm: 1.2,
        rating: 4.8,
        isFenced: true,
        hasWaterFountain: true,
        hasSmallDogArea: true,
        hasShade: true,
        amenities: ['Fenced', 'Water Fountain', 'Small Dog Area', 'Shade'],
        description: 'Spacious double-gated dog park with shaded benches and agility obstacles.',
      ),
      DogPark(
        id: 'park_2',
        name: 'Oak Ridge Bark Run',
        address: '45 Oak Ridge Rd',
        distanceKm: 2.5,
        rating: 4.5,
        isFenced: true,
        hasWaterFountain: true,
        hasSmallDogArea: false,
        hasShade: true,
        amenities: ['Fenced', 'Water Fountain', 'Shade'],
        description: 'Tree-lined off-leash run with gravel paths and free parking.',
      ),
      DogPark(
        id: 'park_3',
        name: 'Riverfront Fetch Field',
        address: '88 Riverside Blvd',
        distanceKm: 3.4,
        rating: 4.7,
        isFenced: false,
        hasWaterFountain: true,
        hasSmallDogArea: true,
        hasShade: false,
        amenities: ['Water Fountain', 'Small Dog Area'],
        description: 'Open grassy field beside the river trail, great for energetic dogs.',
      ),
    ];
  }
}
