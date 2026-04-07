import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'item_detail_screen.dart';
import 'checkout_screen.dart';
import 'catalog_screen.dart';

final router = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/home',
      builder: (_, __) => const HomeScreen(),
      routes: [
        // Exercise 3: Sub-route for items
        GoRoute(
          path: 'item/:id',
          builder: (context, state) => ItemDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
    // Exercise 5: Catalog Route
    GoRoute(
      path: '/catalog',
      builder: (_, __) => const CatalogScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (_, __) => const AdaptiveProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (_, __) => const SettingsScreen(),
    ),
  ],
);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF5C5CE0),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}