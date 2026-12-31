import 'package:flutter/foundation.dart';

import '../models/dog_park.dart';
import '../services/park_service.dart';
import '../services/storage_service.dart';

/// Manages dog park list, search filtering, and favorite parks state.
class ParkProvider extends ChangeNotifier {
  final ParkService _parkService;
  final StorageService _storageService;

  List<DogPark> _parks = [];
  Set<String> _favoriteIds = {};
  String _searchQuery = '';

  ParkProvider({
    ParkService? parkService,
    StorageService? storageService,
  })  : _parkService = parkService ?? ParkService(),
        _storageService = storageService ?? StorageService() {
    _parks = _parkService.getNearbyParks();
    _loadFavorites();
  }

  List<DogPark> get parks {
    if (_searchQuery.isEmpty) return List.unmodifiable(_parks);
    final query = _searchQuery.toLowerCase();
    return _parks
        .where((p) =>
            p.name.toLowerCase().contains(query) ||
            p.address.toLowerCase().contains(query))
        .toList();
  }

  List<DogPark> get favoriteParks =>
      _parks.where((p) => _favoriteIds.contains(p.id)).toList();

  bool isFavorite(String parkId) => _favoriteIds.contains(parkId);

  void updateSearch(String query) {
    _searchQuery = query.trim();
    notifyListeners();
  }

  Future<void> toggleFavorite(String parkId) async {
    if (_favoriteIds.contains(parkId)) {
      _favoriteIds.remove(parkId);
    } else {
      _favoriteIds.add(parkId);
    }
    notifyListeners();
    await _storageService.saveFavoriteIds(_favoriteIds);
  }

  Future<void> _loadFavorites() async {
    _favoriteIds = await _storageService.loadFavoriteIds();
    notifyListeners();
  }
}
