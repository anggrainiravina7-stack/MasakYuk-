import 'package:material_ui/material_ui.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'pantry_screen.dart';
import 'favorites_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeScreen(onTabChange: _onTabSelected),
      const SearchScreen(),
      const PantryScreen(),
      FavoritesScreen(onNavigateToHome: _onTabSelected),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: FavoritesService(),
        builder: (context, _) {
          final favCount = FavoritesService().favoriteIds.length;

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: _onTabSelected,
              backgroundColor: Colors.white,
              indicatorColor: AppTheme.primaryLight,
              elevation: 0,
              height: 65,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home, color: AppTheme.primaryDark),
                  label: 'Beranda',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.search_outlined),
                  selectedIcon: Icon(Icons.search, color: AppTheme.primaryDark),
                  label: 'Cari Resep',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.kitchen_outlined),
                  selectedIcon: Icon(Icons.kitchen, color: AppTheme.primaryDark),
                  label: 'Kulkas Kos',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: favCount > 0,
                    label: Text(
                      favCount.toString(),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                    backgroundColor: AppTheme.danger,
                    child: const Icon(Icons.favorite_border),
                  ),
                  selectedIcon: Badge(
                    isLabelVisible: favCount > 0,
                    label: Text(
                      favCount.toString(),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                    backgroundColor: AppTheme.danger,
                    child: const Icon(Icons.favorite, color: AppTheme.danger),
                  ),
                  label: 'Favorit',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
