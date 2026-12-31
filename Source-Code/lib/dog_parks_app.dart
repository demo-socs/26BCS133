import 'package:material_ui/material_ui.dart';

import 'screens/explore_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/reports_screen.dart';
import 'theme/dog_parks_theme.dart';

/// Root widget for DogParksNear with 5-tab bottom navigation.
class DogParksNearApp extends StatefulWidget {
  const DogParksNearApp({super.key});

  @override
  State<DogParksNearApp> createState() => _DogParksNearAppState();
}

class _DogParksNearAppState extends State<DogParksNearApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        onExplore: () => _selectTab(1),
        onFavorites: () => _selectTab(2),
        onProfile: () => _selectTab(4),
      ),
      const ExploreScreen(),
      const FavoritesScreen(),
      const ReportsScreen(),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'DogParksNear',
      debugShowCheckedModeBanner: false,
      theme: DogParksTheme.light,
      darkTheme: DogParksTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.map_outlined),
              selectedIcon: Icon(Icons.map),
              label: 'Explore Map',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_outline),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined),
              selectedIcon: Icon(Icons.assignment),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
