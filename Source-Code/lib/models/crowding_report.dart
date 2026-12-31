/// Reported crowding level for a dog-friendly location.
enum CrowdingLevel {
  quiet,
  moderatelyCrowded,
  veryCrowded;

  String get label => switch (this) {
        CrowdingLevel.quiet => 'Quiet',
        CrowdingLevel.moderatelyCrowded => 'Moderately Crowded',
        CrowdingLevel.veryCrowded => 'Very Crowded',
      };
}

/// A community-submitted crowding report with timestamp.
class CrowdingReport {
  final String id;
  final String placeName;
  final CrowdingLevel level;
  final String note;
  final DateTime timestamp;

  const CrowdingReport({
    required this.id,
    required this.placeName,
    required this.level,
    required this.timestamp,
    this.note = '',
  });
}
