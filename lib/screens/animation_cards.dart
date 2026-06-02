import 'package:flutter/material.dart';
import '../widgets/expandable_card.dart';

class Ex1AnimationsScreen extends StatelessWidget {
  const Ex1AnimationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expandable Cards')),
      body: ListView(
        padding: const EdgeInsets.only(top: 16),
        children: const [
          ExpandableCard(
            title: 'What are Implicit Animations?',
            content: Text('Widgets prefixed with "Animated" automatically interpolate between old and new values over a set duration. They are perfect for state-driven UI changes.'),
          ),
          ExpandableCard(
            title: 'Why use composition?',
            content: Text('Building a custom widget like this keeps your main screen clean. The parent just passes the title and content, and this widget manages its own internal open/closed state.'),
          ),
        ],
      ),
    );
  }
}