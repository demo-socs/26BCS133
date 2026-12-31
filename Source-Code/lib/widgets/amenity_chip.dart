import 'package:material_ui/material_ui.dart';

/// Compact chip displaying a dog park amenity.
class AmenityChip extends StatelessWidget {
  final String label;

  const AmenityChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );
  }
}
