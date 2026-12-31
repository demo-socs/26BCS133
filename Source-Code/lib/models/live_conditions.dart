/// Fetch state for live condition data.
/// Never fabricates live readings when offline or unconfigured.
enum LiveDataState {
  loading,
  available,
  offline,
  unavailable,
}

/// Snapshot of live conditions for a location from a configured data source.
class LiveConditions {
  final LiveDataState state;
  final String? weatherSummary;
  final String? crowdingSummary;
  final String? locationStatus;
  final String? sourceLabel;
  final DateTime? updatedAt;

  const LiveConditions({
    required this.state,
    this.weatherSummary,
    this.crowdingSummary,
    this.locationStatus,
    this.sourceLabel,
    this.updatedAt,
  });

  const LiveConditions.loading() : this(state: LiveDataState.loading);

  const LiveConditions.offline() : this(state: LiveDataState.offline);

  const LiveConditions.unavailable() : this(state: LiveDataState.unavailable);
}
