import 'package:flutter/material.dart';
import 'animation_cards.dart';
import 'compass_screen.dart';
import 'gallery_screen.dart';
import 'geo_gallery_screen.dart';
import 'selfie_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> exercises = [
      '1. Expandable Card',
      '2. Hero Gallery',
      '3. Selfie Camera',
      '4. Live Compass',
      '5. Geo-Gallery',
    ];

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Advanced UI Labs',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // First row: 3 buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 3; i++)
                  _ExerciseButton(
                    label: exercises[i],
                    onTap: () async {
                      if (i == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Ex1AnimationsScreen(),
                          ),
                        );
                      }
                      if (i == 1) {
                        final sampleImages = List.generate(
                          12,
                          (index) =>
                              'https://picsum.photos/seed/${index + 10}/500/500',
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => GalleryScreen(imageUrls: sampleImages),
                          ),
                        );
                      }
                      if (i == 2) {
                        final String? savedImagePath = await Navigator.push<String>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Ex3SelfieScreen(),
                          ),
                        );
                        if (savedImagePath != null && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Selfie saved: $savedImagePath'),
                              backgroundColor: Colors.teal,
                            ),
                          );
                        }
                      }
                    },
                  ),
              ],
            ),

            const SizedBox(height: 4),

            // Second row: 2 buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ExerciseButton(
                  label: exercises[3],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Ex4CompassScreen(),
                      ),
                    );
                  },
                ),
                _ExerciseButton(
                  label: exercises[4],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GeoGalleryScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _ExerciseButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(150, 80),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
