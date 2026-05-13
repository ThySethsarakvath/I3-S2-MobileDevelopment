import 'package:flutter/material.dart';

class SwipeCardScreen extends StatefulWidget {
  const SwipeCardScreen({super.key});

  @override
  State<SwipeCardScreen> createState() => _SwipeState();
}

class _SwipeState extends State<SwipeCardScreen> {
  String _action = 'Swipe the card!';
  Color _color = Colors.blue;

  void _updateState(String action, Color color) {
    setState(() {
      _action = action;
      _color = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gesture Card')),
      body: Center(
        child: GestureDetector(
          onHorizontalDragEnd: (details) {
            final velocity = details.primaryVelocity ?? 0;

            if (velocity < 0) {
              _updateState('Skipped ✗', Colors.red);
            } else if (velocity > 0) {
              _updateState('Liked ✓', Colors.green);
            }
          },
          onDoubleTap: () {
            _updateState('Super Liked ★', Colors.amber);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: 300,
            height: 400,
            decoration: BoxDecoration(
              color: _color,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                )
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.touch_app, color: Colors.white, size: 50),
                  const SizedBox(height: 20),
                  Text(
                    _action,
                    style: const TextStyle(
                      color: Colors.white, 
                      fontSize: 26, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Try Left/Right Swipe or Double Tap',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}