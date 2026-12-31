import 'package:material_ui/material_ui.dart';

import '../models/fencing_status.dart';
import '../theme/dog_parks_theme.dart';

/// Displays a clear, color-coded fencing status badge for any location.
class FencingBadge extends StatelessWidget {
  final FencingStatus status;

  const FencingBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (IconData icon, Color color) = switch (status) {
      FencingStatus.fenced => (Icons.fence, scheme.primary),
      FencingStatus.partiallyFenced => (
          Icons.fence_outlined,
          DogParksTheme.accentBark,
        ),
      FencingStatus.notFenced => (Icons.no_accounts, scheme.error),
      FencingStatus.unknown => (Icons.help_outline, scheme.outline),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DogParksSpacing.sm + 2,
        vertical: DogParksSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(DogParksRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
