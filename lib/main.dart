import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'providers/favorites_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await favoritesManager.init();
  runApp(const CookChefGuideApp());
}

class CookChefGuideApp extends StatelessWidget {
  const CookChefGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cook Chef Guide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
      ),
      home: const SplashScreen(),
    );
  }
}
