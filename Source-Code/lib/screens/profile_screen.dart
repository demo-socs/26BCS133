import 'package:material_ui/material_ui.dart';

/// User preferences and app info screen.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Text('DogParksNear preferences and settings.'),
      ),
    );
  }
}
