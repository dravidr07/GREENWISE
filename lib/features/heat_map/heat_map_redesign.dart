import 'package:flutter/material.dart';

class HeatMapPage extends StatefulWidget {
  const HeatMapPage({super.key});

  @override
  State<HeatMapPage> createState() => _HeatMapPageState();
}

class _HeatMapPageState extends State<HeatMapPage> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> hotspots = [
    {
      'name': 'Market Area',
      'temperature': 42,
      'level': 'Critical',
      'description': 'High heat due to dense buildings and limited shade.',
      'action': 'Plant shade trees and create shaded public spaces.',
      'icon': Icons.storefront,
    },
    {
      'name': 'Bus Stand',
      'temperature': 40,
      'level': 'High',
      'description': 'Open waiting area with very little tree cover.',
      'action': 'Install shade structures and plant native trees.',
      'icon': Icons.directions_bus,
    },
    {
      'name': 'Main Road',
      'temperature': 39,
      'level': 'High',
      'description': 'Road surface and nearby buildings retain heat.',
      'action': 'Develop roadside green corridors.',
      'icon': Icons.route,
    },
    {
      'name': 'School Zone',
      'temperature': 36,
      'level': 'Moderate',
      'description': 'Moderate heat with some existing vegetation.',
      'action': 'Increase playground and boundary tree coverage.',
      'icon': Icons.school,
    },
    {
      'name': 'Residential Area',
      'temperature': 39,
      'level': 'High',
      'description': 'Limited greenery between residential buildings.',
      'action': 'Encourage household and street-side plantations.',
      'icon': Icons.home,
    },
  ];

  Color getHeatColor(int temperature) {
    if (temperature >= 42) return Colors.red;
    if (temperature >= 39) return Colors.deepOrange;
    if (temperature >= 37) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final selected = hotspots[selectedIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F3),
      appBar: AppBar(
        title: const Text(
          'Village Heat Map',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF176B45),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF176B45),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.public, color: Colors.white, size: 32),
                  SizedBox(height: 10),
                  Text(
                    'Understand Your Village Climate',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Identify warmer locations and prioritize greenery.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Temperature Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _statCard('Highest', '42°C', Icons.thermostat, Colors.red),
                const SizedBox(width: 10),
                _statCard(
                  'Locations',
                  '${hotspots.length}',
                  Icons.location_on,
                  Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'Village Hotspots',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'Select a location to view its details and suggested action.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: List.generate(hotspots.length, (index) {
                  final item = hotspots[index];
                  final isSelected = selectedIndex == index;
                  final color = getHeatColor(item['temperature'] as int);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFE8F3EC)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF176B45)
                                : Colors.black12,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: color.withValues(alpha: 0.12),
                              child: Icon(
                                item['icon'] as IconData,
                                color: color,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'] as String,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    item['level'] as String,
                                    style: TextStyle(
                                      color: color,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${item['temperature']}°C',
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Selected Location Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.black12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        selected['icon'] as IconData,
                        color: getHeatColor(selected['temperature'] as int),
                        size: 28,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          selected['name'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '${selected['temperature']}°C',
                        style: TextStyle(
                          color: getHeatColor(selected['temperature'] as int),
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Text(
                    'Observation',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(selected['description'] as String),
                  const SizedBox(height: 16),
                  const Text(
                    'Recommended Action',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(selected['action'] as String),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.deepOrange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Demonstration data only. Temperatures are sample values, not live sensor readings or verified satellite measurements.',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(title, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
