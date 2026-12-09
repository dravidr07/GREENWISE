import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'features/cooling_planner/cooling_planner_page.dart';
import 'features/impact_monitoring/impact_monitoring_page.dart';
import 'features/community/community_page.dart';
import 'features/authority/authority_dashboard_page.dart';
import 'features/waste_management/waste_management_page_fixed.dart';
import 'features/voice_assistant/voice_assistant_page.dart';
import 'features/household_waste/household_waste_page.dart';
import 'features/agriculture/ai_crop_disease_page.dart';

import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/role_selection_page.dart';
import 'features/auth/role_login_page.dart';
import 'features/auth/panchayat_dashboard_page.dart';
import 'features/auth/villager_dashboard_page.dart';
import 'features/worker_management/worker_management_page.dart';
import 'features/household_waste/ai_waste_classification_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const GreenWiseApp());
}

class GreenWiseApp extends StatelessWidget {
  const GreenWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GREENWISE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const RoleSelectionPage(),
        '/panchayat-login': (context) => const RoleLoginPage(role: 'Panchayat'),
        '/villager-login': (context) => const RoleLoginPage(role: 'Villager'),
        '/panchayat-dashboard': (context) => const PanchayatDashboardPage(),
        '/villager-dashboard': (context) => const VillagerDashboardPage(),

        '/heat-map': (context) => const HeatMapPage(),
        '/tree-planner': (context) => const TreePlannerPage(),
        '/reports': (context) => const ReportsPage(),
        '/waste-management': (context) => const WasteManagementPage(),

        '/waste-management-villager': (context) => const WasteManagementPage(),
        '/household-waste-villager': (context) => const HouseholdWastePage(),

        '/household-waste-panchayat': (context) => const HouseholdWastePage(),

        '/authority': (context) => const AuthorityDashboardPage(),
        '/community': (context) => const CommunityPage(),
        '/impact': (context) => const ImpactMonitoringPage(),
        '/cooling': (context) => const CoolingPlannerPage(),
        '/voice-assistant': (context) => const VoiceAssistantPage(),
        '/worker-management': (context) => const WorkerManagementPage(),
        '/worker-login': (context) => const RoleLoginPage(role: 'Worker'),
'/ai-crop-disease': (context) =>
    const AICropDiseasePage(),
        '/ai-waste-classification': (context) =>
            const AIWasteClassificationPage(),
        '/worker-dashboard': (context) => const WorkerManagementPage(),
      },
    );
  }
}

class GreenWiseDashboard extends StatefulWidget {
  const GreenWiseDashboard({super.key});

  @override
  State<GreenWiseDashboard> createState() => _GreenWiseDashboardState();
}

class _GreenWiseDashboardState extends State<GreenWiseDashboard> {
  int selectedIndex = 0;

  final List<String> titles = [
    'Dashboard',
    'Heat Map',
    'Tree Planner',
    'Reports',
    'Waste Management',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.eco, color: Color(0xFF16845B), size: 24),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GREENWISE',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  'Smart Village Development',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Voice Assistant',
            onPressed: () {
              Navigator.pushNamed(context, '/voice-assistant');
            },
            icon: const Icon(Icons.record_voice_over_outlined),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: const [
          DashboardHome(),
          HeatMapPage(),
          TreePlannerPage(),
          ReportsPage(),
          WasteManagementPage(),
          AuthorityDashboardPage(),
          CommunityPage(),
          ImpactMonitoringPage(),
          CoolingPlannerPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },


        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Heat Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.park_outlined),
            selectedIcon: Icon(Icons.park),
            label: 'Tree Plan',
          ),
          NavigationDestination(
            icon: Icon(Icons.assessment_outlined),
            selectedIcon: Icon(Icons.assessment),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.delete_outline),
            selectedIcon: Icon(Icons.delete),
            label: 'Waste',
          ),
          NavigationDestination(
            icon: Icon(Icons.admin_panel_settings_outlined),
            selectedIcon: Icon(Icons.admin_panel_settings),
            label: 'Authority',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: 'Community',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Impact',
          ),
          NavigationDestination(
            icon: Icon(Icons.ac_unit_outlined),
            selectedIcon: Icon(Icons.ac_unit),
            label: 'Cooling',
          ),
        ],
      ),
    );
  }
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Village Overview ðŸŒ±',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Monitor heat, greenery and sustainability',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          const SizedBox(height: 18),

          // Location selector
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: const Row(
              children: [
                Icon(Icons.location_on, color: Color(0xFF16845B)),
                SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Selected Village',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      Text(
                        'Nagpur, India',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const SectionTitle(
            title: 'Urban Heat Map',
            subtitle: 'Heat intensity and hotspot locations',
          ),
          const SizedBox(height: 12),
          const HeatMapCard(),
          const SizedBox(height: 22),

          const SectionTitle(
            title: 'Village Impact',
            subtitle: 'Proposed environmental improvements',
          ),
          const SizedBox(height: 12),

          const Row(
            children: [
              Expanded(
                child: MetricCard(
                  icon: Icons.park,
                  title: 'Trees Required',
                  value: '120',
                  subtitle: 'Proposed trees',
                  color: Color(0xFF16845B),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: MetricCard(
                  icon: Icons.thermostat,
                  title: 'Cooling Impact',
                  value: '4Â°C',
                  subtitle: 'Expected cooling',
                  color: Colors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: MetricCard(
                  icon: Icons.currency_rupee,
                  title: 'Estimated Cost',
                  value: 'â‚¹2.8L',
                  subtitle: 'Implementation',
                  color: Colors.blue,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: MetricCard(
                  icon: Icons.location_on,
                  title: 'Hotspots',
                  value: '5',
                  subtitle: 'Identified areas',
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          const SectionTitle(
            title: 'Tree Plantation Plan',
            subtitle: 'Recommended species distribution',
          ),
          const SizedBox(height: 12),
          const TreePlanCard(),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TreePlannerPage()),
                );
              },
              icon: const Icon(Icons.assignment_turned_in),
              label: const Text(
                'View Implementation Plan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF16845B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'GREENWISE â€¢ Building greener villages',
              style: TextStyle(color: Colors.grey.shade500, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionTitle({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

class HeatMapCard extends StatelessWidget {
  const HeatMapCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 245,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF263D37),
      ),
      child: Stack(
        children: [
          // Illustrative map background
          Positioned.fill(child: CustomPaint(painter: VillageMapPainter())),

          // Heat zones
          Positioned(
            left: 65,
            top: 45,
            child: _heatZone(90, Colors.red.withValues(alpha: 0.75)),
          ),
          Positioned(
            right: 45,
            top: 28,
            child: _heatZone(65, Colors.orange.withValues(alpha: 0.8)),
          ),
          Positioned(
            left: 35,
            bottom: 30,
            child: _heatZone(65, Colors.orange.withValues(alpha: 0.75)),
          ),
          Positioned(
            right: 65,
            bottom: 30,
            child: _heatZone(75, Colors.red.withValues(alpha: 0.65)),
          ),

          const Positioned(
            top: 12,
            left: 12,
            child: _MapLabel(text: 'VILLAGE HEAT INTENSITY'),
          ),

          const Positioned(left: 90, top: 82, child: HotspotPin(number: '1')),
          const Positioned(right: 62, top: 62, child: HotspotPin(number: '2')),
          const Positioned(
            left: 135,
            bottom: 45,
            child: HotspotPin(number: '3'),
          ),
          const Positioned(left: 38, top: 150, child: HotspotPin(number: '4')),
          const Positioned(
            right: 45,
            bottom: 58,
            child: HotspotPin(number: '5'),
          ),

          Positioned(
            left: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Row(
                children: [
                  _LegendDot(color: Colors.green, label: 'Low'),
                  SizedBox(width: 10),
                  _LegendDot(color: Colors.orange, label: 'Medium'),
                  SizedBox(width: 10),
                  _LegendDot(color: Colors.red, label: 'High'),
                ],
              ),
            ),
          ),
          const Positioned(
            top: 12,
            right: 12,
            child: Icon(Icons.fullscreen, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _heatZone(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0.03)],
        ),
      ),
    );
  }
}

class VillageMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.13)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final landPaint = Paint()..color = const Color(0xFF425D49);

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), landPaint);

    for (int i = 0; i < 9; i++) {
      final path = Path()
        ..moveTo(0, i * 34.0)
        ..lineTo(size.width, i * 27.0 + 10);
      canvas.drawPath(path, roadPaint);
    }

    for (int i = 0; i < 7; i++) {
      final path = Path()
        ..moveTo(i * 65.0, 0)
        ..lineTo(i * 52.0 + 25, size.height);
      canvas.drawPath(path, roadPaint);
    }

    final riverPaint = Paint()
      ..color = const Color(0xFF3C9DA0).withValues(alpha: 0.6)
      ..strokeWidth = 13
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final river = Path()
      ..moveTo(size.width * 0.76, 0)
      ..cubicTo(
        size.width * 0.58,
        size.height * 0.35,
        size.width * 0.93,
        size.height * 0.62,
        size.width * 0.72,
        size.height,
      );
    canvas.drawPath(river, riverPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HotspotPin extends StatelessWidget {
  final String number;

  const HotspotPin({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.red.shade700,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 5)],
      ),
      child: Text(
        number,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _MapLabel extends StatelessWidget {
  final String text;
  const _MapLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 4, backgroundColor: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 9)),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const MetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class TreePlanCard extends StatelessWidget {
  const TreePlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _speciesRow('Neem', 70, 120, const Color(0xFF16845B)),
            const SizedBox(height: 16),
            _speciesRow('Pungam', 30, 120, Colors.orange),
            const SizedBox(height: 16),
            _speciesRow('Banyan', 20, 120, Colors.blue),
            const Divider(height: 25),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Total trees',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '120',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF16845B),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _speciesRow(String name, int count, int total, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                '$count trees',
                maxLines: 1,
                textAlign: TextAlign.right,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: count / total,
            minHeight: 9,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class HeatMapPage extends StatefulWidget {
  const HeatMapPage({super.key});

  @override
  State<HeatMapPage> createState() => _HeatMapPageState();
}

class _HeatMapPageState extends State<HeatMapPage> {
  int selectedHotspot = 0;

  final List<Map<String, String>> hotspots = [
    {
      'name': 'Market Area',
      'severity': 'Very High',
      'temperature': '42Â°C',
      'risk': 'High heat exposure',
      'action': 'Plant shade trees and create shaded pedestrian areas.',
    },
    {
      'name': 'Bus Stand',
      'severity': 'High',
      'temperature': '40Â°C',
      'risk': 'High surface heat',
      'action': 'Add tree cover and shaded waiting spaces.',
    },
    {
      'name': 'Main Road',
      'severity': 'High',
      'temperature': '39Â°C',
      'risk': 'Low shade coverage',
      'action': 'Develop roadside green corridors.',
    },
    {
      'name': 'School Zone',
      'severity': 'Moderate',
      'temperature': '36Â°C',
      'risk': 'Moderate heat exposure',
      'action': 'Create shaded play areas and plant native trees.',
    },
    {
      'name': 'Residential Area',
      'severity': 'High',
      'temperature': '39Â°C',
      'risk': 'Limited green cover',
      'action': 'Encourage household and community tree planting.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final hotspot = hotspots[selectedHotspot];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Village Heat Monitoring',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          'Select a hotspot to explore its details.',
          style: TextStyle(color: Colors.grey.shade600),
        ),
        const SizedBox(height: 18),

        const SizedBox(height: 245, child: HeatMapCard()),
        const SizedBox(height: 22),

        const SectionTitle(
          title: 'Identified Hotspots',
          subtitle: 'Tap a location to view its details',
        ),
        const SizedBox(height: 12),

        ...List.generate(hotspots.length, (index) {
          final item = hotspots[index];
          final isSelected = selectedHotspot == index;

          return Card(
            margin: const EdgeInsets.only(bottom: 9),
            color: isSelected ? Colors.green.shade50 : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF16845B)
                    : Colors.grey.shade200,
              ),
            ),
            child: ListTile(
              onTap: () {
                setState(() {
                  selectedHotspot = index;
                });
              },
              leading: CircleAvatar(
                backgroundColor: Colors.red.shade100,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: Colors.red.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                item['name']!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Heat level: ${item['severity']}'),
              trailing: Icon(
                isSelected ? Icons.check_circle : Icons.chevron_right,
                color: const Color(0xFF16845B),
              ),
            ),
          );
        }),

        const SizedBox(height: 18),

        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SELECTED HOTSPOT',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1,
                  color: Color(0xFF16845B),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                hotspot['name']!,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(height: 25),

              _detailRow(
                Icons.thermostat,
                'Sample temperature',
                hotspot['temperature']!,
              ),
              _detailRow(
                Icons.warning_amber,
                'Heat severity',
                hotspot['severity']!,
              ),
              _detailRow(
                Icons.health_and_safety_outlined,
                'Risk',
                hotspot['risk']!,
              ),

              const SizedBox(height: 12),
              const Text(
                'Recommended Action',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 7),
              Text(
                hotspot['action']!,
                style: TextStyle(color: Colors.grey.shade700, height: 1.5),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
        Text(
          'Note: Temperatures and hotspot assessments are illustrative sample data, not live measurements.',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
        ),
      ],
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF16845B), size: 21),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class TreePlannerPage extends StatelessWidget {
  const TreePlannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'Tree Plantation Planner',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text('Proposed tree allocation for the selected village.'),
        SizedBox(height: 20),
        TreePlanCard(),
        SizedBox(height: 20),
        SectionTitle(
          title: 'Implementation Summary',
          subtitle: 'Proposed project estimates',
        ),
        SizedBox(height: 12),
        SummaryTile(icon: Icons.park, title: 'Total trees', value: '120'),
        SummaryTile(
          icon: Icons.thermostat,
          title: 'Expected cooling',
          value: '4Â°C',
        ),
        SummaryTile(
          icon: Icons.currency_rupee,
          title: 'Estimated cost',
          value: 'â‚¹2.8 lakhs',
        ),
        SummaryTile(
          icon: Icons.calendar_month,
          title: 'Project status',
          value: 'Proposed',
        ),
      ],
    );
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  static const List<Map<String, dynamic>> reports = [
    {
      'icon': Icons.report_problem_outlined,
      'title': 'Village Complaints',
      'description': 'Review and resolve reported village issues',
      'route': '/waste-management',
    },
    {
      'icon': Icons.map_outlined,
      'title': 'Heat Map Report',
      'description': 'Review village heat hotspots',
      'route': '/heat-map',
    },
    {
      'icon': Icons.park_outlined,
      'title': 'Plantation Report',
      'description': 'Review tree plantation plans',
      'route': '/tree-planner',
    },
    {
      'icon': Icons.groups_outlined,
      'title': 'Community Report',
      'description': 'Review volunteer activities',
      'route': '/community',
    },
    {
      'icon': Icons.insights_outlined,
      'title': 'Impact Report',
      'description': 'Review village development progress',
      'route': '/impact',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Village Reports',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Access village management reports and development activities.',
          style: TextStyle(fontSize: 13, color: AppTheme.secondaryText),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.lightGreen,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.assessment_outlined,
                color: AppTheme.primaryGreen,
                size: 32,
              ),
              SizedBox(width: 13),
              Expanded(
                child: Text(
                  'Panchayat Reporting Centre',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkText,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Available Reports',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 12),
        ...reports.map((report) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  report['icon'] as IconData,
                  color: AppTheme.primaryGreen,
                ),
              ),
              title: Text(
                report['title'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(report['description'] as String),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppTheme.primaryGreen,
              ),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  report['route'] as String,
                  arguments: 'Panchayat',
                );
              },
            ),
          );
        }),
        const SizedBox(height: 16),
        const Text(
          'Note: Report information is based on the current demonstration modules.',
          style: TextStyle(fontSize: 11, color: AppTheme.secondaryText),
        ),
      ],
    );
  }
}

class SummaryTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const SummaryTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF16845B)),
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
