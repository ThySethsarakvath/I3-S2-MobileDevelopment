// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C5CE0),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            const Text(
              'Hello, Student! 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Here's your overview",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Two-Column Cards Row
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    backgroundColor: const Color(0xFFDCE8FF),
                    icon: '📘',
                    value: '12',
                    label: 'COURSES',
                    sublabel: '3 in progress',
                    valueColor: const Color(0xFF3355CC),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    backgroundColor: const Color(0xFFFFDCE8),
                    icon: '🏆',
                    value: '3.8',
                    label: 'GPA',
                    sublabel: 'Top 15%',
                    valueColor: const Color(0xFFCC3355),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // List Tiles
            _buildListTile(
              icon: Icons.access_time_rounded,
              iconColor: const Color(0xFF5C5CE0),
              title: 'Recent Activity',
              subtitle: '2 new updates',
            ),
            _buildListTile(
              icon: Icons.assignment_rounded,
              iconColor: Colors.orange,
              title: 'Assignments',
              subtitle: '3 pending',
            ),
            _buildListTile(
              icon: Icons.settings_rounded,
              iconColor: Colors.grey,
              title: 'Settings',
              subtitle: 'Profile & prefs',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required Color backgroundColor,
    required String icon,
    required String value,
    required String label,
    required String sublabel,
    required Color valueColor,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            // Text content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: valueColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: valueColor,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sublabel,
                  style: TextStyle(
                    fontSize: 12,
                    color: valueColor.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            // Icon overlay (top-right)
            Positioned(
              top: 0,
              right: 0,
              child: Text(icon, style: const TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
      leading: CircleAvatar(
        backgroundColor: iconColor.withOpacity(0.12),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}