import 'package:material_ui/material_ui.dart';

import '../services/directions_service.dart';
import '../services/storage_service.dart';
import '../theme/dog_parks_theme.dart';

/// Simple, professional user profile screen with editable display name,
/// profile avatar, saved locations count, and application preferences.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final StorageService _storageService = StorageService();

  static const List<IconData> _avatarOptions = [
    Icons.pets,
    Icons.park,
    Icons.face,
    Icons.hiking,
  ];

  String _displayName = 'Dog Lover';
  int _avatarIndex = 0;
  int _savedCount = 0;
  bool _useKilometers = true;
  bool _crowdAlerts = true;
  MapApp _preferredMap = MapApp.googleMaps;

  @override
  void initState() {
    super.initState();
    _loadSavedCount();
  }

  Future<void> _loadSavedCount() async {
    final ids = await _storageService.loadFavoriteIds();
    if (!mounted) return;
    setState(() => _savedCount = ids.length);
  }

  Future<void> _editDisplayName() async {
    final controller = TextEditingController(text: _displayName);
    final updated = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Display Name'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Display Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (updated != null && updated.isNotEmpty) {
      setState(() => _displayName = updated);
    }
  }

  void _cycleAvatar() {
    setState(() {
      _avatarIndex = (_avatarIndex + 1) % _avatarOptions.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: DogParksSpacing.sm),
        children: [
          // Profile Header Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(DogParksSpacing.lg),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _cycleAvatar,
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor: scheme.primaryContainer,
                          child: Icon(
                            _avatarOptions[_avatarIndex],
                            size: 36,
                            color: scheme.primary,
                          ),
                        ),
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: scheme.primary,
                          child: Icon(
                            Icons.edit,
                            size: 13,
                            color: scheme.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: DogParksSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_displayName, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(
                          '$_savedCount saved ${_savedCount == 1 ? 'location' : 'locations'}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _editDisplayName,
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: 'Edit display name',
                  ),
                ],
              ),
            ),
          ),

          // Saved Locations
          Card(
            child: ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: const Text('Saved Locations'),
              subtitle: Text('$_savedCount parks, cafes & trails'),
              trailing: const Icon(Icons.chevron_right),
              onTap: _loadSavedCount,
            ),
          ),

          // Preferences Header
          Padding(
            padding: const EdgeInsets.fromLTRB(
              DogParksSpacing.md,
              DogParksSpacing.md,
              DogParksSpacing.md,
              DogParksSpacing.xs,
            ),
            child: Text('Preferences', style: theme.textTheme.titleLarge),
          ),

          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.straighten),
                  title: const Text('Use Kilometers'),
                  subtitle: Text(_useKilometers ? 'km' : 'miles'),
                  value: _useKilometers,
                  onChanged: (v) => setState(() => _useKilometers = v),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_outlined),
                  title: const Text('Crowding Alerts'),
                  subtitle: const Text('Community updates for saved places'),
                  value: _crowdAlerts,
                  onChanged: (v) => setState(() => _crowdAlerts = v),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.map_outlined),
                  title: const Text('Preferred Map App'),
                  trailing: DropdownButton<MapApp>(
                    value: _preferredMap,
                    underline: const SizedBox.shrink(),
                    items: MapApp.values
                        .map(
                          (app) => DropdownMenuItem(
                            value: app,
                            child: Text(app.label),
                          ),
                        )
                        .toList(),
                    onChanged: (app) {
                      if (app != null) setState(() => _preferredMap = app);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
