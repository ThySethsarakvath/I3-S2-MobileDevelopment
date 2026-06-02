import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String url;
  final String tag;

  const DetailScreen({super.key, required this.url, required this.tag});

  @override
  Widget build(BuildContext context) {
    // TODO 4: Scaffold with InteractiveViewer wrapping the Hero
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // InteractiveViewer allows pinch-to-zoom
          Center(
            child: InteractiveViewer(
              minScale: 1.0,
              maxScale: 4.0,
              child: Hero(
                tag: tag,
                child: Image.network(
                  url,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          
          // TODO 5: Close button that pops the route
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  // Navigator.pop automatically triggers the reverse Hero animation
                  onPressed: () => Navigator.pop(context), 
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}