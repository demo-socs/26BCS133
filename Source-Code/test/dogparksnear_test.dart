import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dogparksnear/dog_parks_app.dart';
import 'package:dogparksnear/models/dog_rules.dart';
import 'package:dogparksnear/models/fencing_status.dart';
import 'package:dogparksnear/models/location_filters.dart';
import 'package:dogparksnear/models/search_place.dart';
import 'package:dogparksnear/models/water_access.dart';
import 'package:dogparksnear/services/directions_service.dart';
import 'package:dogparksnear/services/local_database_service.dart';
import 'package:dogparksnear/services/offline_sync_service.dart';
import 'package:dogparksnear/services/photo_upload_service.dart';
import 'package:dogparksnear/services/search_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SearchService', () {
    final service = SearchService();

    test('finds places by name, location, and category', () {
      expect(service.search(query: 'Sunny Paws'), isNotEmpty);
      expect(service.search(query: 'Maple Street'), isNotEmpty);
      expect(service.search(category: PlaceCategory.cafe), isNotEmpty);
      expect(service.search(category: PlaceCategory.trail), isNotEmpty);
    });

    test('returns empty list for unmatched query', () {
      expect(service.search(query: 'nonexistent-place-xyz'), isEmpty);
    });
  });

  group('LocationFilters', () {
    final service = SearchService();

    test('filters by fenced areas and distance', () {
      const filters = LocationFilters(
        fencedOnly: true,
        maxDistanceKm: 2.0,
      );
      final matches = service.search().where(filters.matches).toList();
      expect(matches, isNotEmpty);
      for (final place in matches) {
        expect(place.distanceKm <= 2.0, isTrue);
        expect(
          place.amenities.any((a) => a.toLowerCase().contains('fenced')),
          isTrue,
        );
      }
    });
  });

  group('FencingStatus', () {
    test('returns unknown instead of guessing when missing', () {
      expect(FencingStatus.parse(null), FencingStatus.unknown);
      expect(FencingStatus.parse(''), FencingStatus.unknown);
      expect(FencingStatus.parse('partially fenced'),
          FencingStatus.partiallyFenced);
      expect(FencingStatus.parse('not fenced'), FencingStatus.notFenced);
      expect(FencingStatus.parse('fenced'), FencingStatus.fenced);
    });
  });

  group('WaterAccessInfo & DogRulesInfo', () {
    test('reports clear labels without fabricating data', () {
      const water = WaterAccessInfo();
      expect(water.availabilityLabel, 'Water Availability Unknown');

      const rules = DogRulesInfo();
      expect(rules.verificationStatus, RuleVerificationStatus.unknown);
      expect(rules.displayLeashRequirement, contains('Unknown'));
    });
  });

  group('PhotoUploadService', () {
    test('validates file extension and size', () {
      final service = PhotoUploadService();
      expect(
        () => service.validate(fileName: 'doc.pdf', sizeBytes: 1024),
        throwsA(isA<PhotoValidationException>()),
      );
      expect(
        () => service.validate(
          fileName: 'huge.jpg',
          sizeBytes: PhotoUploadService.maxFileSizeBytes + 1,
        ),
        throwsA(isA<PhotoValidationException>()),
      );
      expect(
        () => service.validate(fileName: 'park.jpg', sizeBytes: 2048),
        returnsNormally,
      );
    });
  });

  group('DirectionsService', () {
    test('falls back gracefully when location permission is missing', () {
      final service = DirectionsService();
      final result = service.prepareDirections(
        destinationName: 'Sunny Paws Park',
        destinationAddress: '120 Greenview Ave',
        preferredApp: MapApp.googleMaps,
        hasLocationPermission: false,
      );
      expect(result.success, isTrue);
      expect(result.uri, isNotNull);
      expect(result.message, contains('permission is off'));
    });
  });

  group('LocalDatabaseService & OfflineSyncService', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('seeds demo data and persists favorites and pending sync queue',
        () async {
      final db = LocalDatabaseService();
      final locations = await db.loadLocations();
      expect(locations, isNotEmpty);
      expect(locations.first['dataLabel'], '[DEMO DATA]');

      await db.saveFavorites({'park_1', 'cafe_1'});
      expect(await db.loadFavorites(), {'park_1', 'cafe_1'});

      final sync = OfflineSyncService(db: db);
      await sync.queuePendingChange(
        type: 'addReport',
        payload: {'id': 'r_sync_1', 'placeName': 'Sunny Paws Park'},
      );
      expect(await sync.getPendingCount(), 1);

      final synced = await sync.syncPendingChanges(isOnline: true);
      expect(synced, 1);
      expect(await sync.getPendingCount(), 0);
    });
  });

  group('DogParksNearApp Navigation', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('renders all 5 bottom navigation tabs', (tester) async {
      await tester.pumpWidget(const DogParksNearApp());
      final navBar = find.byType(NavigationBar);
      expect(
        find.descendant(of: navBar, matching: find.text('Home')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Explore Map')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Favorites')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Reports')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: navBar, matching: find.text('Profile')),
        findsOneWidget,
      );
    });
  });
}
