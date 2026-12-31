import 'package:material_ui/material_ui.dart';

/// Home overview screen for DogParksNear.
class HomeScreen extends StatelessWidget {
  final VoidCallback? onExplore;

  const HomeScreen({super.key, this.onExplore});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DogParksNear')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.pets, size: 64),
              const SizedBox(height: 16),
              Text(
                'Find the best dog parks near you',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onExplore,
                icon: const Icon(Icons.explore),
                label: const Text('Explore Parks'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
