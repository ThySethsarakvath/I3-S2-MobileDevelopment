import 'package:flutter/material.dart';
import 'carts_screen.dart';
import 'paginated_screen.dart';
import 'settings_screen.dart';
import 'notes_screen.dart';
import 'post_cache_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> exercises = ['Ex1', 'Ex2', 'Ex3', 'Ex4', 'Ex5'];

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Local Persistence Labs - Lab7',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 3; i++)
                  _ExerciseButton(
                    label: exercises[i],
                    onTap: () {
                      if (i == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SettingsScreen(),
                          ),
                        );
                      }
                      if (i == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotesScreen(),
                          )
                        );
                      }
                      if (i == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CartScreen(),
                          )
                        );
                      }
                      if (i == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PostCacheScreen(),
                          )
                        );
                      }
                      if (i == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PaginatedScreen(),
                          )
                        );
                      }
                    },
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 3; i < 5; i++)
                  _ExerciseButton(
                    label: exercises[i],
                    onTap: () {
                      if (i == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PostCacheScreen(),
                          ),
                        );
                      }
                      if (i == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PaginatedScreen(),
                          ),
                        );
                      }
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
          minimumSize: const Size(130, 80),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
