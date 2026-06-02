import 'package:flutter/material.dart';
import 'detail_screen.dart';

class GalleryScreen extends StatelessWidget {
  final List<String> imageUrls;
  
  const GalleryScreen({super.key, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Gallery')),
      // TODO 1: GridView.builder with crossAxisCount: 3
      body: GridView.builder(
        padding: const EdgeInsets.all(4),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          final url = imageUrls[index];
          final heroTag = 'img-$index';

          return GestureDetector(
            // TODO 3: On tap → Navigator.push to DetailScreen
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(url: url, tag: heroTag),
                ),
              );
            },
            // TODO 2: Wrap Image.network in Hero
            child: Hero(
              tag: heroTag,
              child: Image.network(
                url,
                fit: BoxFit.cover,
                // Add a placeholder for better UX while loading
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}