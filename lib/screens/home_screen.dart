import 'package:flutter/material.dart';
import '../widgets/student_cart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          StudentCard(
            name: 'Thy Sethasarakvath',
            major: 'Software Engineering',
            year: 2,
            imageUrl: 'assets/images/profile.jpg',
          ),
        ],
      ),
    );
  }
}
