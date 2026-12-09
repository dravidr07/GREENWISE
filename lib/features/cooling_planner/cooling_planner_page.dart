import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class CoolingPlannerPage extends StatefulWidget {
  const CoolingPlannerPage({super.key});

  @override
  State<CoolingPlannerPage> createState() => _CoolingPlannerPageState();
}

class _CoolingPlannerPageState extends State<CoolingPlannerPage> {
  String selectedArea = 'School Road';
  String selectedTree = 'Neem';
  int treeCount = 25;

  final List<String> areas = [
    'School Road',
    'Main Bus Stand',
    'Market Street',
    'Village Park',
    'North Street',
  ];

  final Map<String, Map<String, dynamic>> treeOptions = {
    'Neem': {
      'description': 'Hardy shade tree suitable for village roads.',
      'spacing': '6–8 metres',
      'icon': Icons.park,
    },
    'Pungam': {
      'description': 'Native tree with a broad canopy and shade.',
      'spacing': '6–8 metres',
      'icon': Icons.forest,
    },
    'Banyan': {
      'description': 'Large canopy tree suitable for open spaces.',
      'spacing': '10–15 metres',
      'icon': Icons.nature,
    },
    'Poovarasu': {
      'description': 'Tropical shade tree suitable for warm regions.',
      'spacing': '5–7 metres',
      'icon': Icons.eco,
    },
  };

  int get estimatedCost => treeCount * 250;

  void generatePlan() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.success),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Plantation Plan',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Text(
            'Your demonstration plan is ready.\n\n'
            'Location: $selectedArea\n'
            'Tree species: $selectedTree\n'
            'Number of trees: $treeCount\n'
            'Estimated budget: ₹$estimatedCost\n\n'
            'Before planting, verify soil conditions, available space, '
            'water access and local permissions.',
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tree = treeOptions[selectedTree]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cooling Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryGreen, AppTheme.leafGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.device_thermostat, color: Colors.white, size: 42),
                  SizedBox(height: 14),
                  Text(
                    'Plan a Cooler Village',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Plan tree plantation in important village areas '
                    'to improve greenery and shade.',
                    style: TextStyle(color: Colors.white, height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Information notice
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: AppTheme.primaryGreen),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Create a sample plantation proposal for your village.',
                      style: TextStyle(color: AppTheme.darkText, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            _sectionTitle('1. Select Planting Location'),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: selectedArea,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Village Area',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
              items: areas.map((area) {
                return DropdownMenuItem<String>(
                  value: area,
                  child: Text(area, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedArea = value);
                }
              },
            ),

            const SizedBox(height: 26),

            _sectionTitle('2. Select Tree Species'),
            const SizedBox(height: 12),

            RadioGroup<String>(
              groupValue: selectedTree,
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedTree = value);
                }
              },
              child: Column(
                children: treeOptions.entries.map((entry) {
                  final isSelected = selectedTree == entry.key;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    color: isSelected ? AppTheme.lightGreen : Colors.white,
                    child: RadioListTile<String>(
                      value: entry.key,
                      activeColor: AppTheme.primaryGreen,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      title: Text(
                        entry.key,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${entry.value['description']}\n'
                        'Spacing: ${entry.value['spacing']}',
                        style: const TextStyle(height: 1.4),
                      ),
                      isThreeLine: true,
                      secondary: Icon(
                        entry.value['icon'] as IconData,
                        color: AppTheme.primaryGreen,
                        size: 30,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 18),

            _sectionTitle('3. Number of Trees'),
            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(
                      Icons.park,
                      size: 34,
                      color: AppTheme.primaryGreen,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$treeCount Trees',
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                    Slider(
                      value: treeCount.toDouble(),
                      min: 5,
                      max: 100,
                      divisions: 19,
                      activeColor: AppTheme.primaryGreen,
                      label: '$treeCount',
                      onChanged: (value) {
                        setState(() {
                          treeCount = value.round();
                        });
                      },
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text('5 trees'), Text('100 trees')],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 26),

            _sectionTitle('4. Plantation Summary'),
            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _SummaryRow(label: 'Selected Area', value: selectedArea),
                    const Divider(height: 22),
                    _SummaryRow(label: 'Tree Species', value: selectedTree),
                    const Divider(height: 22),
                    _SummaryRow(label: 'Tree Count', value: '$treeCount trees'),
                    const Divider(height: 22),
                    _SummaryRow(
                      label: 'Plant Spacing',
                      value: tree['spacing'] as String,
                    ),
                    const Divider(height: 22),
                    _SummaryRow(
                      label: 'Estimated Budget',
                      value: '₹$estimatedCost',
                      highlight: true,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Budget display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Estimated Plantation Budget',
                    style: TextStyle(
                      color: AppTheme.darkText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '₹$estimatedCost',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$treeCount saplings × ₹250 (sample rate)',
                    style: const TextStyle(
                      color: AppTheme.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Generate plan button
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: generatePlan,
                icon: const Icon(Icons.auto_awesome),
                label: const Text(
                  'Generate Plantation Plan',
                  textAlign: TextAlign.center,
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Demonstration disclaimer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.orange.withValues(alpha: 0.25),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: AppTheme.warning),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Demonstration estimate only. The budget assumes '
                      '₹250 per sapling. Actual costs may include '
                      'transport, planting, watering and maintenance. '
                      'Tree suitability must be checked locally. '
                      'Cooling benefits are not measured or guaranteed '
                      'by this prototype.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: AppTheme.secondaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: AppTheme.darkText,
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 300;

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.secondaryText,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: highlight ? AppTheme.primaryGreen : AppTheme.darkText,
                  fontSize: highlight ? 16 : 13,
                ),
              ),
            ],
          );
        }

        return Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: AppTheme.secondaryText,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: highlight ? AppTheme.primaryGreen : AppTheme.darkText,
                  fontSize: highlight ? 16 : 13,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
