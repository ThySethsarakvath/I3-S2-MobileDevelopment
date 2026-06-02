import 'package:flutter/material.dart';

class ExpandableCard extends StatefulWidget {
  final String title;
  final Widget content;

  const ExpandableCard({super.key, required this.title, required this.content});

  @override 
  State<ExpandableCard> createState() => _ExpandableCardState();
}

class _ExpandableCardState extends State<ExpandableCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Hugs the contents tightly
        children: [
          // TODO 1: ListTile with title and trailing animated chevron
          ListTile(
            title: Text(
              widget.title, 
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            // TODO 3: Tapping toggles _open with setState
            onTap: () {
              setState(() {
                _open = !_open;
              });
            },
            // TODO 2: AnimatedRotation for the chevron (turns: _open ? 0.5 : 0)
            trailing: AnimatedRotation(
              turns: _open ? 0.5 : 0.0, 
              duration: const Duration(milliseconds: 250), // TODO 4
              curve: Curves.easeInOut,
              child: const Icon(Icons.expand_more),
            ),
          ),
          
          // TODO 1 & 4: AnimatedCrossFade for the content
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(), // Takes up 0 space when closed
            secondChild: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: widget.content, // The custom content passed into the widget
            ),
            crossFadeState: _open ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
            sizeCurve: Curves.easeInOut, // Smoothly animates the height change
          ),
        ],
      ),
    );
  }
}