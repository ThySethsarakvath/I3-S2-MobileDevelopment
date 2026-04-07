import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'checkout_screen.dart';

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
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '👋 Welcome!',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'This is the Home Screen',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),

              // Navigate to Profile
              _buildNavButton(
                context,
                icon: Icons.person_rounded,
                label: 'Go to Profile',
                color: const Color(0xFFEEEEFF),
                iconColor: const Color(0xFF5C5CE0),
                onTap: () => context.push('/profile'),
              ),
              const SizedBox(height: 16),

              // Navigate to Settings
              _buildNavButton(
                context,
                icon: Icons.settings_rounded,
                label: 'Go to Settings',
                color: const Color(0xFFEEFFEE),
                iconColor: Colors.green,
                onTap: () => context.push('/settings'),
              ),
              const SizedBox(height: 16),
              _buildNavButton(
                context,
                icon: Icons.badge_rounded,
                label: 'Test Deep Link (ID: 42)',
                color: const Color(0xFFFFF4EE),
                iconColor: Colors.orange,
                onTap: () => context.push('/home/item/42'),
              ),
              const SizedBox(height: 16),
              _buildNavButton(
                context,
                icon: Icons.shopping_cart_checkout,
                label: 'Start Checkout (Ex 4)',
                color: const Color(0xFFE8F5E9),
                iconColor: Colors.green,
                onTap: () async {
                  // This is the Ex 4 logic we discussed
                  final result = await Navigator.push<String>(
                    context,
                    MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                  );

                  if (context.mounted && result == 'success') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Order placed!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 16),
              _buildNavButton(
                context,
                icon: Icons.grid_view_rounded,
                label: 'View Catalog (Ex 5)',
                color: const Color(0xFFF3E5F5),
                iconColor: Colors.purple,
                onTap: () => context.push('/catalog'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openCheckout(BuildContext context) async {
    // 1. Wait for the result from the Navigator
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
    );

    // 2. Check if the widget is still mounted (Best Practice for async UI)
    if (!context.mounted) return;

    // 3. Task: Show SnackBar if result is 'success'
    if (result == 'success') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Text('Order placed successfully!'),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildNavButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 26),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: iconColor,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: iconColor),
          ],
        ),
      ),
    );
  }
}
