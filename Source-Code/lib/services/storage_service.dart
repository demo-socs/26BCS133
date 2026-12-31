import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';

/// Local persistence wrapper using SharedPreferences.
class StorageService {
  Future<Set<String>> loadFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(AppConstants.favoritesStorageKey) ?? [];
    return list.toSet();
  }

  Future<void> saveFavoriteIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(AppConstants.favoritesStorageKey, ids.toList());
  }
}
