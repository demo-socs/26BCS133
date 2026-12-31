/// Formatting helpers for distances and ratings.
abstract final class DistanceFormatter {
  static String formatKm(double km) {
    if (km < 1) {
      return '${(km * 1000).round()} m';
    }
    return '${km.toStringAsFixed(1)} km';
  }
}
