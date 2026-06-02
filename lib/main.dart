import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/geo_photo.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(GeoPhotoAdapter());
  await Hive.openBox<GeoPhoto>('photos');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Advanced UI Labs',
      home: HomeScreen(),
    );
  }
}