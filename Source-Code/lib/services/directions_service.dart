/// Preferred map application options for navigation.
enum MapApp {
  googleMaps,
  appleMaps,
  defaultGeo;

  String get label => switch (this) {
        MapApp.googleMaps => 'Google Maps',
        MapApp.appleMaps => 'Apple Maps',
        MapApp.defaultGeo => 'Default Maps',
      };
}

/// Result returned when attempting to prepare directions.
class DirectionsResult {
  final bool success;
  final Uri? uri;
  final String message;

  const DirectionsResult({
    required this.success,
    this.uri,
    required this.message,
  });
}

/// Builds navigation links for preferred map apps and handles missing
/// location permissions gracefully by falling back to destination-only routing.
class DirectionsService {
  Uri buildDirectionsUri({
    required String destinationName,
    required String destinationAddress,
    MapApp preferredApp = MapApp.googleMaps,
    bool hasLocationPermission = false,
  }) {
    final encodedDest = Uri.encodeComponent(
      destinationAddress.trim().isNotEmpty
          ? '$destinationName, $destinationAddress'
          : destinationName,
    );

    return switch (preferredApp) {
      MapApp.googleMaps => Uri.parse(
          hasLocationPermission
              ? 'https://www.google.com/maps/dir/?api=1&destination=$encodedDest&travelmode=walking'
              : 'https://www.google.com/maps/search/?api=1&query=$encodedDest',
        ),
      MapApp.appleMaps => Uri.parse(
          hasLocationPermission
              ? 'https://maps.apple.com/?daddr=$encodedDest&dirflg=w'
              : 'https://maps.apple.com/?q=$encodedDest',
        ),
      MapApp.defaultGeo => Uri.parse('geo:0,0?q=$encodedDest'),
    };
  }

  DirectionsResult prepareDirections({
    required String destinationName,
    required String destinationAddress,
    MapApp preferredApp = MapApp.googleMaps,
    bool hasLocationPermission = false,
  }) {
    if (destinationName.trim().isEmpty && destinationAddress.trim().isEmpty) {
      return const DirectionsResult(
        success: false,
        message: 'Destination address is unavailable for this location.',
      );
    }

    final uri = buildDirectionsUri(
      destinationName: destinationName,
      destinationAddress: destinationAddress,
      preferredApp: preferredApp,
      hasLocationPermission: hasLocationPermission,
    );

    final message = hasLocationPermission
        ? 'Ready to navigate to $destinationName in ${preferredApp.label}.'
        : 'Location permission is off — opening $destinationName location in ${preferredApp.label} without live origin routing.';

    return DirectionsResult(
      success: true,
      uri: uri,
      message: message,
    );
  }
}
