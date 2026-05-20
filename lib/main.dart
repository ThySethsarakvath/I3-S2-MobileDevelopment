import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/prefs_service.dart';
import 'models/cart_item.dart';
import 'models/post.dart';
import 'package:hive_flutter/hive_flutter.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(PostAdapter());
  
  try {
    await Hive.openBox<CartItem>('cart');
  } catch (e) {
    try {
      await Hive.deleteBoxFromDisk('cart');
    } catch (_) {}
    await Hive.openBox<CartItem>('cart');
  }
  
  try {
    await Hive.openBox<Post>('posts');
  } catch (e) {
    try {
      await Hive.deleteBoxFromDisk('posts');
    } catch (_) {}
    await Hive.openBox<Post>('posts');
  }
  await Hive.openBox<Post>('paginated_posts');

  final prefs = PrefsService();
  final savedThemeString = await prefs.getTheme();
  themeNotifier.value = prefs.getThemeModeFromString(savedThemeString);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentThemeMode, child) {
        return MaterialApp(
          title: 'Local Persistence Labs',
          debugShowCheckedModeBanner: false,
          themeMode: currentThemeMode,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          home: const HomeScreen(),
        );
      },
    );
  }
}
