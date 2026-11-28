import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'screens/main_navigation_screen.dart';
import 'services/favorites_service.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Initialize persistent favorites
  await FavoritesService().init();

  runApp(const MasakYukApp());
}

class MasakYukApp extends StatelessWidget {
  const MasakYukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Masak Apa Hari Ini?',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(),
    );
  }
}
