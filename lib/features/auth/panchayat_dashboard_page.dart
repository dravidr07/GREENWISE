import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class PanchayatDashboardPage extends StatelessWidget {
  const PanchayatDashboardPage({super.key});

  static const List<Map<String, dynamic>> modules = [
    {
      'icon': Icons.map_outlined,
      'title': 'Village Heat Map',
      'description': 'View village hotspots',
      'route': '/heat-map',
    },
    {
      'icon': Icons.park_outlined,
      'title': 'Tree Planner',
      'description': 'Plan plantation activities',
      'route': '/tree-planner',
    },
    {
      'icon': Icons.delete_outline,
      'title': 'Village Complaints',
      'description': 'Review and resolve all village issues',
      'route': '/waste-management',
    },
    {
      'icon': Icons.recycling_outlined,
      'title': 'Household Waste',
      'description': 'Monitor segregation and collection',
      'route': '/household-waste-panchayat',
    },
    {
      'icon': Icons.assignment_outlined,
      'title': 'Reports',
      'description': 'Review village reports',
      'route': '/reports',
    },
    {
      'icon': Icons.groups_outlined,
      'title': 'Community',
      'description': 'Manage volunteers',
      'route': '/community',
    },
    {
      'icon': Icons.insights_outlined,
      'title': 'Impact Monitoring',
      'description': 'Track development progress',
      'route': '/impact',
    },
    {
      'icon': Icons.ac_unit,
      'title': 'Cooling Planner',
      'description': 'Plan green cooling areas',
      'route': '/cooling',
    },
    {
      'icon': Icons.admin_panel_settings_outlined,
      'title': 'Authority',
      'description': 'Manage village activities',
      'route': '/authority',
    },
    {
      'icon': Icons.engineering_outlined,
      'title': 'Worker Management',
      'description': 'Manage workers and assign village tasks',
      'route': '/worker-management',
    },

    {
      'icon': Icons.document_scanner_outlined,
      'title': 'AI Waste Classification',
      'description': 'Identify and segregate waste using AI',
      'route': '/ai-waste-classification',
    },
    {
      'icon': Icons.grass,
      'title': 'AI Crop Disease Detection',
      'description': 'Identify crop diseases and view prevention advice',
      'route': '/ai-crop-disease',
    },
  ];

  void openModule(BuildContext context, String route) {
    Navigator.pushNamed(context, route, arguments: 'Panchayat');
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
            Icon(Icons.eco, color: AppTheme.primaryGreen),
            SizedBox(width: 9),
            Text('GREENWISE', style: TextStyle(fontWeight: FontWeight.bold)),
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
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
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
                    Icon(Icons.account_balance, color: Colors.white, size: 34),
                    SizedBox(height: 16),
                    Text(
                      'Welcome, Panchayat Official!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Manage village development and build a cleaner, greener community.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'PANCHAYAT ADMINISTRATION',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Village Overview',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Sample dashboard indicators',
                style: TextStyle(color: AppTheme.secondaryText, fontSize: 12),
              ),
              const SizedBox(height: 14),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: const [
                  _OverviewCard(
                    icon: Icons.delete_outline,
                    title: 'Village Issues',
                    value: 'Demo',
                    color: AppTheme.warning,
                  ),
                  _OverviewCard(
                    icon: Icons.park_outlined,
                    title: 'Plantation',
                    value: 'Demo',
                    color: AppTheme.success,
                  ),
                  _OverviewCard(
                    icon: Icons.groups_outlined,
                    title: 'Volunteers',
                    value: 'Demo',
                    color: Colors.blue,
                  ),
                  _OverviewCard(
                    icon: Icons.task_alt,
                    title: 'Development',
                    value: 'Demo',
                    color: AppTheme.primaryGreen,
                  ),
                ],
              ),

              const SizedBox(height: 26),
              const Text(
                'Management Modules',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Select a module to continue',
                style: TextStyle(color: AppTheme.secondaryText, fontSize: 13),
              ),
              const SizedBox(height: 14),

              GridView.builder(
                itemCount: modules.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  final module = modules[index];

                  return _ModuleCard(
                    icon: module['icon'] as IconData,
                    title: module['title'] as String,
                    description: module['description'] as String,
                    onTap: () => openModule(context, module['route'] as String),
                  );
                },
              ),

              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'GREENWISE â€¢ Smart Village Development',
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

class _OverviewCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _OverviewCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE6EDE7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppTheme.darkText,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: AppTheme.secondaryText),
          ),
        ],
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ModuleCard({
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
          padding: const EdgeInsets.all(13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primaryGreen, size: 25),
              ),
              const SizedBox(height: 12),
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
