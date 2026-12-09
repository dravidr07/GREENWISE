import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class VillagerDashboardPage extends StatelessWidget {
  const VillagerDashboardPage({super.key});

  static const List<Map<String, dynamic>> modules = [
    {
      'icon': Icons.track_changes_outlined,
      'title': 'My Complaints',
      'description': 'Track your reported issues',
      'route': '/waste-management-villager',
    },
    {
      'icon': Icons.recycling_outlined,
      'title': 'Household Waste',
      'description': 'Segregate waste and request collection',
      'route': '/household-waste-villager',
    },
    {
      'icon': Icons.map_outlined,
      'title': 'Village Heat Map',
      'description': 'Explore village hotspots',
      'route': '/heat-map',
    },
    {
      'icon': Icons.park_outlined,
      'title': 'Tree Plantation',
      'description': 'View plantation plans',
      'route': '/tree-planner',
    },
    {
      'icon': Icons.campaign_outlined,
      'title': 'Announcements',
      'description': 'Read village updates',
      'route': '/community',
    },
    {
      'icon': Icons.volunteer_activism_outlined,
      'title': 'Volunteer Activities',
      'description': 'Participate in activities',
      'route': '/community',
    },
    {
      'icon': Icons.insights_outlined,
      'title': 'Village Progress',
      'description': 'Explore development progress',
      'route': '/impact',
    },
  ];

  void openModule(BuildContext context, String route) {
    Navigator.pushNamed(context, route, arguments: 'Villager');
  }

  void logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Icon(Icons.eco, color: AppTheme.primaryGreen, size: 27),
            SizedBox(width: 9),
            Text(
              'GREENWISE',
              style: TextStyle(
                color: AppTheme.darkText,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/voice-assistant');
            },
            tooltip: 'Voice Assistant',
            icon: const Icon(Icons.record_voice_over_outlined),
          ),
          IconButton(
            onPressed: () => logout(context),
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _WelcomeBanner(),
              const SizedBox(height: 20),
              _QuickActionCard(
                onTap: () => openModule(context, '/waste-management-villager'),
              ),
              const SizedBox(height: 26),
              const _SectionHeading(
                title: 'Village Services',
                subtitle: 'Explore services available to you',
              ),
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth < 360 ? 1 : 2;

                  return GridView.builder(
                    itemCount: modules.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 166,
                    ),
                    itemBuilder: (context, index) {
                      final module = modules[index];

                      return _VillagerServiceCard(
                        icon: module['icon'] as IconData,
                        title: module['title'] as String,
                        description: module['description'] as String,
                        onTap: () =>
                            openModule(context, module['route'] as String),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.eco_outlined,
                      color: AppTheme.primaryGreen,
                      size: 25,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Together, we can build a cleaner, greener village.',
                        style: TextStyle(
                          color: AppTheme.darkText,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'GREENWISE | Together for a Better Village',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.secondaryText, fontSize: 11),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryGreen, AppTheme.leafGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.home_work_outlined, color: Colors.white, size: 34),
          SizedBox(height: 16),
          Text(
            'Welcome to Your Village!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your voice matters. Participate in making your village cleaner, greener and better.',
            style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
          ),
          SizedBox(height: 14),
          Text(
            'VILLAGER COMMUNITY PORTAL',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final VoidCallback onTap;

  const _QuickActionCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.lightGreen,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.add_alert_outlined,
                  color: AppTheme.primaryGreen,
                  size: 27,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Report a Village Problem',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.darkText,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Report waste, water, roads and other issues',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios,
                size: 17,
                color: AppTheme.primaryGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(color: AppTheme.secondaryText, fontSize: 13),
        ),
      ],
    );
  }
}

class _VillagerServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _VillagerServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primaryGreen, size: 25),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppTheme.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
