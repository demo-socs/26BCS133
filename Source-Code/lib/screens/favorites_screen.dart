import 'package:material_ui/material_ui.dart';

/// Saved favorite dog parks screen.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: const Center(
        child: Text('Your favorite dog parks will appear here.'),
      ),
    );
  }
}
