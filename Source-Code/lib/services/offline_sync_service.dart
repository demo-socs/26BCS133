import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'local_database_service.dart';

/// Queues pending changes while offline and synchronizes them when
/// connectivity returns, while keeping cached locations and favorites readable.
class OfflineSyncService {
  static const String _pendingQueueKey = 'dogparksnear_pending_sync_queue';
  static const String _lastSyncKey = 'dogparksnear_last_sync_at';

  final LocalDatabaseService _db;

  OfflineSyncService({LocalDatabaseService? db})
      : _db = db ?? LocalDatabaseService();

  Future<List<Map<String, dynamic>>> loadCachedLocations() =>
      _db.loadLocations();

  Future<Set<String>> loadCachedFavorites() => _db.loadFavorites();

  Future<List<Map<String, dynamic>>> getPendingChanges() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_pendingQueueKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  Future<int> getPendingCount() async => (await getPendingChanges()).length;

  Future<void> queuePendingChange({
    required String type,
    required Map<String, dynamic> payload,
  }) async {
    final queue = await getPendingChanges();
    queue.add({
      'type': type,
      'payload': payload,
      'queuedAt': DateTime.now().toIso8601String(),
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pendingQueueKey, jsonEncode(queue));
  }

  /// Flushes queued offline changes when connectivity is restored.
  /// Returns the number of synchronized items.
  Future<int> syncPendingChanges({bool isOnline = true}) async {
    if (!isOnline) return 0;

    final queue = await getPendingChanges();
    if (queue.isEmpty) return 0;

    for (final change in queue) {
      final type = change['type'] as String?;
      final payload =
          (change['payload'] as Map<String, dynamic>?) ?? const {};

      if (type == 'addReport') {
        await _db.addCrowdingReport(payload);
      } else if (type == 'addPhoto') {
        await _db.addPhotoReference(payload);
      }
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pendingQueueKey);
    await prefs.setString(_lastSyncKey, DateTime.now().toIso8601String());
    return queue.length;
  }

  Future<DateTime?> getLastSyncTime() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_lastSyncKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }
}
