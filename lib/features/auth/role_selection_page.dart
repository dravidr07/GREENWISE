import 'package:flutter/material.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  static const Color primaryGreen = Color(0xFF16845B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F5),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.eco, size: 75, color: primaryGreen),
                const SizedBox(height: 12),
                const Text(
                  'GREENWISE',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: primaryGreen,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Smart Village Development Platform',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54, fontSize: 14),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Welcome!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Select your login type to continue',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 28),
                _roleCard(
                  context,
                  title: 'Panchayat Official',
                  subtitle: 'Manage village development',
                  icon: Icons.account_balance,
                  onTap: () {
                    Navigator.pushNamed(context, '/panchayat-login');
                  },
                ),
                const SizedBox(height: 18),
                _roleCard(
                  context,
                  title: 'Villager',
                  subtitle: 'Report issues and participate',
                  icon: Icons.groups,
                  onTap: () {
                    Navigator.pushNamed(context, '/villager-login');
                  },
                ),
                const SizedBox(height: 18),
                _roleCard(
                  context,
                  title: 'Village Worker',
                  subtitle: 'View assigned tasks and mark attendance',
                  icon: Icons.engineering_outlined,
                  onTap: () {
                    Navigator.pushNamed(context, '/worker-login');
                  },
                ),
                const SizedBox(height: 32),
                const Text(
                  'Building cleaner and greener villages',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black45, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 2,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFFE5F3E9),
                  child: Icon(icon, size: 30, color: primaryGreen),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: primaryGreen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
