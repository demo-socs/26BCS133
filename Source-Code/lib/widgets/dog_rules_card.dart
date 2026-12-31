import 'package:material_ui/material_ui.dart';

import '../models/dog_rules.dart';
import '../theme/dog_parks_theme.dart';
import 'amenity_chip.dart';

/// Displays dog-friendly rules with explicit verification status.
class DogRulesCard extends StatelessWidget {
  final DogRulesInfo rules;

  const DogRulesCard({
    super.key,
    required this.rules,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final (IconData statusIcon, Color statusColor) =
        switch (rules.verificationStatus) {
      RuleVerificationStatus.verified => (Icons.verified, scheme.primary),
      RuleVerificationStatus.unverified => (
          Icons.info_outline,
          DogParksTheme.accentBark,
        ),
      RuleVerificationStatus.unknown => (Icons.help_outline, scheme.outline),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(DogParksSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Dog Rules', style: theme.textTheme.titleMedium),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DogParksSpacing.sm,
                    vertical: DogParksSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(DogParksRadius.pill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 14, color: statusColor),
                      const SizedBox(width: 4),
                      Text(
                        rules.verificationStatus.label,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: DogParksSpacing.sm + 4),
            _RuleRow(
              icon: Icons.pets,
              title: 'Leash Requirement',
              value: rules.displayLeashRequirement,
            ),
            const SizedBox(height: DogParksSpacing.sm),
            _RuleRow(
              icon: Icons.map_outlined,
              title: 'Allowed Dog Areas',
              value: rules.displayAllowedAreas,
            ),
            if (rules.restrictions.isNotEmpty) ...[
              const SizedBox(height: DogParksSpacing.sm),
              Text('Restrictions', style: theme.textTheme.labelLarge),
              const SizedBox(height: DogParksSpacing.xs),
              for (final item in rules.restrictions)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.remove_circle_outline,
                        size: 16,
                        color: scheme.error,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(item, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
            ],
            if (rules.otherFacilities.isNotEmpty) ...[
              const SizedBox(height: DogParksSpacing.sm),
              Text('Other Facilities', style: theme.textTheme.labelLarge),
              const SizedBox(height: DogParksSpacing.xs),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: rules.otherFacilities
                    .map((f) => AmenityChip(label: f))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _RuleRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: DogParksSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.labelLarge),
              Text(value, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
