import 'package:flutter/material.dart';
import 'profile_cart.dart';
import 'products_cart.dart';
import 'dashboard.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C5CE0),
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNavBox(
              context,
              icon: Icons.person_rounded,
              label: 'Profile',
              color: const Color(0xFFEEEEFF),
              iconColor: const Color(0xFF5C5CE0),
              destination: const ProfileCard(),
            ),
            const SizedBox(width: 16),
            _buildNavBox(
              context,
              icon: Icons.shopping_cart_rounded,
              label: 'Shop',
              color: const Color(0xFFFFEEEE),
              iconColor: Colors.redAccent,
              destination: const ProductCard(),
            ),
            const SizedBox(width: 16),
            _buildNavBox(
              context,
              icon: Icons.dashboard_rounded,
              label: 'Dashboard',
              color: const Color(0xFFEEFFEE),
              iconColor: Colors.green,
              destination: const DashboardScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavBox(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required Color iconColor,
    required Widget destination,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destination),
        ),
        child: Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.0),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: iconColor),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: iconColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
