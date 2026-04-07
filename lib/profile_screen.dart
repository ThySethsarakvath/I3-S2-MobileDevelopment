import 'package:flutter/material.dart';

class AdaptiveProfileScreen extends StatelessWidget {
  const AdaptiveProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C5CE0),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;

          if (isWide) {
            // Wide screen: 2-column layout
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _AvatarSection(isWide: true),
                Expanded(child: _DetailSection(isWide: isWide)),
              ],
            );
          } else {
            // Narrow screen: single-column layout
            return SingleChildScrollView(
              child: Column(
                children: [
                  const _AvatarSection(isWide: false),
                  _DetailSection(isWide: isWide),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

//Avatar Section
class _AvatarSection extends StatelessWidget {
  final bool isWide;
  const _AvatarSection({required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isWide ? 280 : double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF5C5CE0), Color(0xFF7B7BF0)],
        ),
        borderRadius: isWide
            ? const BorderRadius.only(
                bottomRight: Radius.circular(32),
              )
            : const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Profile image — using local asset
          CircleAvatar(
            radius: isWide ? 60 : 50,
            backgroundColor: Colors.white,
            backgroundImage: const AssetImage('assets/images/profile.jpg'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Bro Vath',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Software Engineering',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 16),
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              '🎓 Year 3',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

//Detail Section
class _DetailSection extends StatelessWidget {
  final bool isWide;
  const _DetailSection({required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats row
          Row(
            children: [
              Expanded(child: _StatCard(value: '8', label: 'Courses', icon: '📚')),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(value: '3.5', label: 'GPA', icon: '🏆')),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(value: '64', label: 'Credits', icon: '⭐')),
            ],
          ),

          const SizedBox(height: 24),

          // About
          const Text(
            'About',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Passionate software engineering student with a love for building beautiful mobile apps. Currently exploring Flutter and Dart.',
            style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.6),
          ),

          const SizedBox(height: 24),

          // Info tiles
          _InfoTile(icon: Icons.email_rounded, label: 'bro.vath@example.com'),
          _InfoTile(icon: Icons.phone_rounded, label: '+855 12 345 678'),
          _InfoTile(icon: Icons.location_on_rounded, label: 'Phnom Penh, Cambodia'),

          const SizedBox(height: 24),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5C5CE0),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Follow', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF5C5CE0),
                    side: const BorderSide(color: Color(0xFF5C5CE0)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Message', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//Reusable Widgets
class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final String icon;
  const _StatCard({required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5C5CE0),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF5C5CE0).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF5C5CE0)),
          ),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
        ],
      ),
    );
  }
}