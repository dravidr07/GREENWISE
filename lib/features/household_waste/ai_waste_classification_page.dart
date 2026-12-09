import 'package:flutter/material.dart';

class AIWasteClassificationPage extends StatefulWidget {
  const AIWasteClassificationPage({super.key});

  @override
  State<AIWasteClassificationPage> createState() =>
      _AIWasteClassificationPageState();
}

class _AIWasteClassificationPageState extends State<AIWasteClassificationPage> {
  String selectedWaste = 'Wet Waste';
  bool classified = false;

  final Map<String, Map<String, String>> results = {
    'Wet Waste': {
      'type': 'Organic / Wet Waste',
      'confidence': '96%',
      'advice':
          'Place in a green bin. Convert suitable organic waste into compost.',
    },
    'Dry Waste': {
      'type': 'Recyclable / Dry Waste',
      'confidence': '94%',
      'advice': 'Separate plastic, paper, glass and metal. Send recyclable items for recycling.',
    },
    'E-Waste': {
      'type': 'Electronic Waste',
      'confidence': '98%',
      'advice': 'Keep batteries and electronic items separate. Give them to an authorized e-waste collection centre.',
    },
    'Reject Waste': {
      'type': 'Non-Recyclable Waste',
      'confidence': '91%',
      'advice': 'Keep separate from recyclable waste and follow local waste collection guidelines.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final result = results[selectedWaste]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Waste Classification'),
        backgroundColor: const Color(0xFF176B45),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.document_scanner_outlined,
              size: 75,
              color: Color(0xFF176B45),
            ),
            const SizedBox(height: 12),
            const Text(
              'Smart Waste Identifier',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select a waste category to see a sample AI classification.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 25),
            const Text(
              'Select Waste Category',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: selectedWaste,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.recycling),
              ),
              items: results.keys.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedWaste = value;
                    classified = false;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => setState(() => classified = true),
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Classify Waste'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF176B45),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            if (classified) ...[
              const SizedBox(height: 25),
              Card(
                color: const Color(0xFFE8F3EB),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Text(
                            'Classification Result',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(
                        result['type']!,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text('Demo confidence: ${result['confidence']}'),
                      const Divider(height: 25),
                      const Text(
                        'Recommended Action',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(result['advice']!),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'DEMO MODE: This is a sample result, not an actual AI image prediction.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.deepOrange, fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
