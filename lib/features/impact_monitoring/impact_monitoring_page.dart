import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class ImpactMonitoringPage extends StatelessWidget {
  const ImpactMonitoringPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Impact Monitoring',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryGreen, AppTheme.leafGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.eco, color: Colors.white, size: 40),
                  SizedBox(height: 14),
                  Text(
                    'Village Environmental Impact',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Track environmental activities and measure '
                    'progress towards a cleaner, greener village.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Demonstration data notice
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppTheme.primaryGreen),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Demonstration data only. These figures are '
                      'sample estimates, not verified live measurements.',
                      style: TextStyle(color: AppTheme.darkText, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Impact Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Illustrative environmental indicators',
              style: TextStyle(color: AppTheme.secondaryText, fontSize: 13),
            ),
            const SizedBox(height: 14),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: const [
                _ImpactCard(
                  title: 'Trees Planted',
                  value: '120',
                  subtitle: 'Sample estimate',
                  icon: Icons.park,
                  color: Color(0xFF2E8B57),
                ),
                _ImpactCard(
                  title: 'Waste Collected',
                  value: '850 kg',
                  subtitle: 'Sample estimate',
                  icon: Icons.recycling,
                  color: Color(0xFFE69A24),
                ),
                _ImpactCard(
                  title: 'Volunteers',
                  value: '55',
                  subtitle: 'Sample participants',
                  icon: Icons.groups,
                  color: Color(0xFF3978B8),
                ),
                _ImpactCard(
                  title: 'Hotspots',
                  value: '5',
                  subtitle: 'Sample locations',
                  icon: Icons.location_on,
                  color: Color(0xFFD9534F),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              'Environmental Progress',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Sample progress against proposed targets',
              style: TextStyle(color: AppTheme.secondaryText, fontSize: 13),
            ),
            const SizedBox(height: 14),

            const _ProgressCard(
              title: 'Tree Plantation',
              current: 120,
              target: 200,
              unit: 'trees',
              color: Color(0xFF2E8B57),
            ),
            const _ProgressCard(
              title: 'Waste Collection',
              current: 850,
              target: 1000,
              unit: 'kg',
              color: Color(0xFFE69A24),
            ),
            const _ProgressCard(
              title: 'Volunteer Participation',
              current: 55,
              target: 100,
              unit: 'people',
              color: Color(0xFF3978B8),
            ),

            const SizedBox(height: 24),

            const Text(
              'Sustainability Highlights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 12),

            const _HighlightCard(
              icon: Icons.park,
              title: 'Greener Village',
              description:
                  'Tree plantation activities support greener public '
                  'spaces and improve village surroundings.',
              color: Color(0xFF2E8B57),
            ),
            const _HighlightCard(
              icon: Icons.delete_sweep,
              title: 'Cleaner Surroundings',
              description:
                  'Community waste collection encourages responsible '
                  'waste disposal and cleaner streets.',
              color: Color(0xFFE69A24),
            ),
            const _HighlightCard(
              icon: Icons.people_alt,
              title: 'Community Participation',
              description:
                  'Volunteer activities encourage residents to work '
                  'together for village development.',
              color: Color(0xFF3978B8),
            ),
            const _HighlightCard(
              icon: Icons.thermostat,
              title: 'Heat Reduction Planning',
              description:
                  'Tree plantation and cooling plans can help address '
                  'identified village heat hotspots.',
              color: Color(0xFFD9534F),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.flag_outlined, color: AppTheme.primaryGreen),
                      SizedBox(width: 8),
                      Text(
                        'GREENWISE Goal',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Build a cleaner, greener and more sustainable '
                    'village through community participation, '
                    'environmental monitoring and data-driven planning.',
                    style: TextStyle(color: AppTheme.darkText, height: 1.6),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Center(
              child: Text(
                'GREENWISE • Impact Monitoring',
                style: TextStyle(color: AppTheme.secondaryText, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// IMPACT OVERVIEW CARD
class _ImpactCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _ImpactCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 5),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ENVIRONMENTAL PROGRESS CARD
class _ProgressCard extends StatelessWidget {
  final String title;
  final int current;
  final int target;
  final String unit;
  final Color color;

  const _ProgressCard({
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = target > 0
        ? (current / target).clamp(0.0, 1.0)
        : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
                Text(
                  '${(progress * 100).round()}%',
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 13),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: Colors.grey.shade200,
                color: color,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '$current / $target $unit',
              style: const TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SUSTAINABILITY HIGHLIGHT CARD
class _HighlightCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _HighlightCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(description),
        ),
      ),
    );
  }
}
