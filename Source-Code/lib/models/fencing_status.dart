/// Clear fencing classification for dog parks, cafes, and trails.
/// Unavailable data is explicitly represented as [unknown] instead of guessed.
enum FencingStatus {
  fenced,
  partiallyFenced,
  notFenced,
  unknown;

  String get label => switch (this) {
        FencingStatus.fenced => 'Fenced',
        FencingStatus.partiallyFenced => 'Partially Fenced',
        FencingStatus.notFenced => 'Not Fenced',
        FencingStatus.unknown => 'Unknown',
      };

  String get description => switch (this) {
        FencingStatus.fenced =>
          'Fully enclosed perimeter suitable for off-leash play.',
        FencingStatus.partiallyFenced =>
          'Only certain sections are fenced; supervise dogs near open edges.',
        FencingStatus.notFenced =>
          'Open area with no perimeter fence; keep dogs leashed.',
        FencingStatus.unknown =>
          'Fencing information is not available for this location.',
      };

  /// Safely resolves fencing status from raw metadata without guessing.
  static FencingStatus parse(String? rawValue) {
    if (rawValue == null || rawValue.trim().isEmpty) {
      return FencingStatus.unknown;
    }
    final normalized = rawValue.trim().toLowerCase();
    if (normalized.contains('partial')) return FencingStatus.partiallyFenced;
    if (normalized.contains('not fenced') ||
        normalized.contains('unfenced') ||
        normalized.contains('no fence')) {
      return FencingStatus.notFenced;
    }
    if (normalized.contains('fenced')) return FencingStatus.fenced;
    return FencingStatus.unknown;
  }
}
