import 'package:material_ui/material_ui.dart';

import '../models/crowding_report.dart';
import '../theme/dog_parks_theme.dart';

/// Community crowding reports screen allowing users to submit Quiet,
/// Moderately Crowded, or Very Crowded updates and view recent reports.
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  static const List<String> _locations = [
    'Sunny Paws Park',
    'Oak Ridge Bark Run',
    'Riverfront Fetch Field',
    'Bark & Brew Cafe',
    'Pinecrest Loop Trail',
  ];

  final List<CrowdingReport> _reports = [
    CrowdingReport(
      id: 'r1',
      placeName: 'Sunny Paws Park',
      level: CrowdingLevel.quiet,
      note: 'Only a few dogs near the small dog zone.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 18)),
    ),
    CrowdingReport(
      id: 'r2',
      placeName: 'Bark & Brew Cafe',
      level: CrowdingLevel.moderatelyCrowded,
      note: 'Patio is about half full.',
      timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 5)),
    ),
    CrowdingReport(
      id: 'r3',
      placeName: 'Oak Ridge Bark Run',
      level: CrowdingLevel.veryCrowded,
      note: 'Weekend meetup in progress.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
  ];

  String _selectedPlace = _locations.first;
  CrowdingLevel _selectedLevel = CrowdingLevel.quiet;
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submitReport() {
    final report = CrowdingReport(
      id: 'r_${DateTime.now().millisecondsSinceEpoch}',
      placeName: _selectedPlace,
      level: _selectedLevel,
      note: _noteController.text.trim(),
      timestamp: DateTime.now(),
    );
    setState(() {
      _reports.insert(0, report);
      _noteController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Submitted: ${report.placeName} is ${report.level.label}',
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }

  Color _colorForLevel(CrowdingLevel level, ColorScheme scheme) {
    return switch (level) {
      CrowdingLevel.quiet => scheme.primary,
      CrowdingLevel.moderatelyCrowded => DogParksTheme.accentBark,
      CrowdingLevel.veryCrowded => scheme.error,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Crowding Reports')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: DogParksSpacing.sm),
        children: [
          // Disclaimer banner
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DogParksSpacing.md,
              vertical: DogParksSpacing.xs,
            ),
            child: Container(
              padding: const EdgeInsets.all(DogParksSpacing.sm + 4),
              decoration: BoxDecoration(
                color: scheme.secondaryContainer,
                borderRadius: BorderRadius.circular(DogParksRadius.md),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.groups_outlined,
                    size: 20,
                    color: scheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: DogParksSpacing.sm),
                  Expanded(
                    child: Text(
                      'Community-submitted information — conditions may change.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSecondaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Submit report card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(DogParksSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Report Current Crowding',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: DogParksSpacing.sm),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPlace,
                    decoration: const InputDecoration(labelText: 'Location'),
                    items: _locations
                        .map(
                          (name) => DropdownMenuItem(
                            value: name,
                            child: Text(name),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedPlace = value);
                      }
                    },
                  ),
                  const SizedBox(height: DogParksSpacing.sm),
                  Wrap(
                    spacing: DogParksSpacing.sm,
                    children: CrowdingLevel.values.map((level) {
                      return ChoiceChip(
                        label: Text(level.label),
                        selected: _selectedLevel == level,
                        onSelected: (_) =>
                            setState(() => _selectedLevel = level),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: DogParksSpacing.sm),
                  TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      hintText: 'Optional note (e.g., shade, mud, meetup)',
                    ),
                  ),
                  const SizedBox(height: DogParksSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _submitReport,
                      icon: const Icon(Icons.send),
                      label: const Text('Submit Report'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              DogParksSpacing.md,
              DogParksSpacing.md,
              DogParksSpacing.md,
              DogParksSpacing.xs,
            ),
            child: Text('Recent Reports', style: theme.textTheme.titleLarge),
          ),

          // Recent reports list
          for (final report in _reports)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: _colorForLevel(report.level, scheme)
                      .withValues(alpha: 0.15),
                  child: Icon(
                    Icons.groups,
                    color: _colorForLevel(report.level, scheme),
                  ),
                ),
                title: Text(report.placeName),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (report.note.isNotEmpty) Text(report.note),
                    Text(
                      'Community-submitted • ${_formatTimestamp(report.timestamp)}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                trailing: Chip(
                  label: Text(report.level.label),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
