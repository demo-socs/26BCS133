import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Reliable offline-first local storage backed by SharedPreferences
/// (the database technology supported by the common-template pubspec.yaml).
///
/// Stores locations, facilities, favorites, photo references, and crowding
/// reports. Initial sample records are clearly labelled as `[DEMO DATA]`.
class LocalDatabaseService {
  static const String _locationsKey = 'db_dogparksnear_locations';
  static const String _favoritesKey = 'db_dogparksnear_favorites';
  static const String _photosKey = 'db_dogparksnear_photo_refs';
  static const String _reportsKey = 'db_dogparksnear_crowding_reports';
  static const String _seededKey = 'db_dogparksnear_demo_seeded';

  Future<void> ensureSeeded() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_seededKey) == true) return;

    await prefs.setString(_locationsKey, jsonEncode(_demoLocations));
    await prefs.setStringList(_favoritesKey, const ['park_1']);
    await prefs.setString(_photosKey, jsonEncode(_demoPhotoRefs));
    await prefs.setString(_reportsKey, jsonEncode(_demoReports));
    await prefs.setBool(_seededKey, true);
  }

  Future<List<Map<String, dynamic>>> loadLocations() async {
    await ensureSeeded();
    return _readList(_locationsKey);
  }

  Future<void> saveLocations(List<Map<String, dynamic>> locations) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_locationsKey, jsonEncode(locations));
  }

  Future<Set<String>> loadFavorites() async {
    await ensureSeeded();
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_favoritesKey) ?? const []).toSet();
  }

  Future<void> saveFavorites(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, ids.toList());
  }

  Future<List<Map<String, dynamic>>> loadPhotoReferences() async {
    await ensureSeeded();
    return _readList(_photosKey);
  }

  Future<void> addPhotoReference(Map<String, dynamic> photoRef) async {
    final items = await loadPhotoReferences();
    items.add(photoRef);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_photosKey, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> loadCrowdingReports() async {
    await ensureSeeded();
    return _readList(_reportsKey);
  }

  Future<void> addCrowdingReport(Map<String, dynamic> report) async {
    final items = await loadCrowdingReports();
    items.insert(0, report);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_reportsKey, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> _readList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  // Clearly labelled sample records for offline preview & testing.
  static const List<Map<String, dynamic>> _demoLocations = [
    {
      'id': 'park_1',
      'name': 'Sunny Paws Park',
      'category': 'park',
      'address': '120 Greenview Ave',
      'distanceKm': 1.2,
      'rating': 4.8,
      'fencingStatus': 'fenced',
      'waterAvailable': true,
      'facilities': ['Fenced', 'Water Fountain', 'Small Dog Area', 'Shade'],
      'isDemoData': true,
      'dataLabel': '[DEMO DATA]',
    },
    {
      'id': 'cafe_1',
      'name': 'Bark & Brew Cafe',
      'category': 'cafe',
      'address': '14 Maple Street',
      'distanceKm': 0.8,
      'rating': 4.9,
      'fencingStatus': 'partiallyFenced',
      'waterAvailable': true,
      'facilities': ['Patio Seating', 'Water Bowls', 'Pup Cups'],
      'isDemoData': true,
      'dataLabel': '[DEMO DATA]',
    },
    {
      'id': 'trail_1',
      'name': 'Pinecrest Loop Trail',
      'category': 'trail',
      'address': 'North Forest Entry',
      'distanceKm': 3.2,
      'rating': 4.8,
      'fencingStatus': 'notFenced',
      'waterAvailable': false,
      'facilities': ['Easy', 'Shaded', 'Trailhead Parking'],
      'isDemoData': true,
      'dataLabel': '[DEMO DATA]',
    },
  ];

  static const List<Map<String, dynamic>> _demoPhotoRefs = [
    {
      'id': 'photo_demo_1',
      'placeId': 'park_1',
      'fileName': 'demo_sunny_paws.png',
      'isDemoData': true,
      'dataLabel': '[DEMO DATA]',
    },
  ];

  static final List<Map<String, dynamic>> _demoReports = [
    {
      'id': 'report_demo_1',
      'placeId': 'park_1',
      'placeName': 'Sunny Paws Park',
      'level': 'quiet',
      'note': '[DEMO DATA] Sample community report — few dogs present.',
      'timestamp': DateTime.now()
          .subtract(const Duration(minutes: 25))
          .toIso8601String(),
      'isDemoData': true,
      'dataLabel': '[DEMO DATA]',
    },
  ];
}
