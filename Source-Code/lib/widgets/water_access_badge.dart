import 'package:material_ui/material_ui.dart';

import '../models/water_access.dart';
import '../theme/dog_parks_theme.dart';

/// Displays drinking water availability and facility labels with clear icons.
class WaterAccessBadge extends StatelessWidget {
  final WaterAccessInfo info;

  const WaterAccessBadge({
    super.key,
    required this.info,
  });

  IconData _iconFor(WaterFacility facility) => switch (facility) {
        WaterFacility.drinkingFountain => Icons.water_drop,
        WaterFacility.waterBowls => Icons.pets,
        WaterFacility.refillStation => Icons.local_drink,
        WaterFacility.creekAccess => Icons.waves,
        WaterFacility.none => Icons.water_drop_outlined,
        WaterFacility.unknown => Icons.help_outline,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final available = info.drinkingWaterAvailable;
    final statusColor = switch (available) {
      true => scheme.primary,
      false => scheme.error,
      null => scheme.outline,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              available == true
                  ? Icons.water_drop
                  : available == false
                      ? Icons.water_drop_outlined
                      : Icons.help_outline,
              size: 18,
              color: statusColor,
            ),
            const SizedBox(width: 6),
            Text(
              info.availabilityLabel,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: statusColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        if (info.facilities.isNotEmpty) ...[
          const SizedBox(height: DogParksSpacing.xs),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: info.facilities
                .map(
                  (facility) => Chip(
                    avatar: Icon(_iconFor(facility), size: 14),
                    label: Text(facility.label),
                    visualDensity: VisualDensity.compact,
                  ),
                )
                .toList(),
          ),
        ],
        if (info.notes.isNotEmpty) ...[
          const SizedBox(height: DogParksSpacing.xs),
          Text(info.notes, style: theme.textTheme.bodySmall),
        ],
      ],
    );
  }
}
