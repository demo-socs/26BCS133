import 'package:material_ui/material_ui.dart';

import '../theme/dog_parks_theme.dart';

/// Community park condition reports screen for DogParksNear.
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  static const List<({String park, String note, String status})> _reports = [
    (
      park: 'Sunny Paws Park',
      note: 'Water fountain working well; grass freshly mowed.',
      status: 'Good',
    ),
    (
      park: 'Oak Ridge Bark Run',
      note: 'North gate latch is slightly stiff.',
      status: 'Notice',
    ),
    (
      park: 'Riverfront Fetch Field',
      note: 'Trail near the creek is muddy after morning rain.',
      status: 'Advisory',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: DogParksSpacing.sm),
        itemCount: _reports.length,
        itemBuilder: (context, index) {
          final report = _reports[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.assignment_outlined),
              ),
              title: Text(report.park),
              subtitle: Text(report.note),
              trailing: Chip(label: Text(report.status)),
            ),
          );
        },
      ),
    );
  }
}
