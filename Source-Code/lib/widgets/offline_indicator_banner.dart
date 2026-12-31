import 'package:material_ui/material_ui.dart';

import '../theme/dog_parks_theme.dart';

/// Clear banner displayed when the device is offline or has pending sync items.
class OfflineIndicatorBanner extends StatelessWidget {
  final bool isOffline;
  final int pendingCount;
  final bool isSyncing;
  final VoidCallback? onSyncPressed;

  const OfflineIndicatorBanner({
    super.key,
    required this.isOffline,
    this.pendingCount = 0,
    this.isSyncing = false,
    this.onSyncPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (!isOffline && pendingCount == 0 && !isSyncing) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bgColor = isOffline ? scheme.errorContainer : scheme.secondaryContainer;
    final fgColor =
        isOffline ? scheme.onErrorContainer : scheme.onSecondaryContainer;

    final message = isSyncing
        ? 'Synchronizing $pendingCount pending changes…'
        : isOffline
            ? pendingCount > 0
                ? 'Offline mode • Showing cached data ($pendingCount pending sync)'
                : 'Offline mode • Showing cached locations & favorites'
            : '$pendingCount pending changes ready to sync';

    return Material(
      color: bgColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DogParksSpacing.md,
          vertical: DogParksSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(
              isOffline ? Icons.cloud_off : Icons.sync,
              size: 18,
              color: fgColor,
            ),
            const SizedBox(width: DogParksSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: fgColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (!isOffline && !isSyncing && onSyncPressed != null)
              TextButton(
                onPressed: onSyncPressed,
                child: Text('Sync', style: TextStyle(color: fgColor)),
              ),
          ],
        ),
      ),
    );
  }
}
