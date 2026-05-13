// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'crud_screen.dart';
import 'graphql_screen.dart';
import 'infinite_screen.dart';
import 'register_screen.dart';
import 'search_screen.dart';
import 'swipe_card_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> exercises = [
      'Ex 1', 'Ex 2', 'Ex 3',
      'Ex 4', 'Ex 5', 'Ex 6'
    ];

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Mobile Dev Exercises',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            SizedBox(
              height: 300, 
              width: 400,
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columns
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.5, // Makes them "small rectangles"
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      backgroundColor: Colors.blueGrey[50],
                    ),
                    onPressed: () {
                      if (index == 0) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                      }
                      if (index == 1) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CrudScreen()));
                      }
                      if (index == 2) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
                      }
                      if (index == 3) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const InfiniteScreen()));
                      }
                      if (index == 4) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const GraphqlScreen()));
                      }
                      if (index == 5) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const SwipeCardScreen()));
                      }
                    },
                    child: Text(exercises[index], textAlign: TextAlign.center),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}