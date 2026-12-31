import 'package:material_ui/material_ui.dart';

import '../models/live_conditions.dart';
import '../theme/dog_parks_theme.dart';

/// Displays live weather, crowding updates, and location status with explicit
/// loading, offline, and unavailable states. Never generates fake live data.
class LiveConditionsSection extends StatelessWidget {
  final LiveConditions conditions;
  final VoidCallback? onRetry;

  const LiveConditionsSection({
    super.key,
    required this.conditions,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DogParksSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Live Conditions',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (conditions.sourceLabel != null)
                  Text(
                    conditions.sourceLabel!,
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
            const SizedBox(height: DogParksSpacing.sm + 4),
            switch (conditions.state) {
              LiveDataState.loading => const Padding(
                  padding: EdgeInsets.symmetric(vertical: DogParksSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                ),
              LiveDataState.offline => _StateMessage(
                  icon: Icons.cloud_off_outlined,
                  title: 'You are offline',
                  message:
                      'Connect to the internet to check live weather and location status.',
                  color: scheme.outline,
                  onRetry: onRetry,
                ),
              LiveDataState.unavailable => _StateMessage(
                  icon: Icons.info_outline,
                  title: 'Live data unavailable',
                  message:
                      'No live weather or status data source is currently configured.',
                  color: DogParksTheme.accentBark,
                  onRetry: onRetry,
                ),
              LiveDataState.available => Column(
                  children: [
                    _ConditionRow(
                      icon: Icons.wb_sunny_outlined,
                      label: 'Weather',
                      value: conditions.weatherSummary ?? 'Unavailable',
                    ),
                    const SizedBox(height: DogParksSpacing.sm),
                    _ConditionRow(
                      icon: Icons.groups_outlined,
                      label: 'Crowding Updates',
                      value: conditions.crowdingSummary ?? 'Unavailable',
                    ),
                    const SizedBox(height: DogParksSpacing.sm),
                    _ConditionRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location Status',
                      value: conditions.locationStatus ?? 'Unavailable',
                    ),
                  ],
                ),
            },
          ],
        ),
      ),
    );
  }
}

class _ConditionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ConditionRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: DogParksSpacing.sm),
        Expanded(
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
        Text(value, style: theme.textTheme.labelLarge),
      ],
    );
  }
}

class _StateMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final Color color;
  final VoidCallback? onRetry;

  const _StateMessage({
    required this.icon,
    required this.title,
    required this.message,
    required this.color,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: DogParksSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.labelLarge?.copyWith(color: color),
                  ),
                  Text(message, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
        if (onRetry != null) ...[
          const SizedBox(height: DogParksSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Retry'),
            ),
          ),
        ],
      ],
    );
  }
}
