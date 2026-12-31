import 'package:material_ui/material_ui.dart';

/// Explore nearby dog parks screen.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: const Center(
        child: Text('Nearby dog parks will appear here.'),
      ),
    );
  }
}
