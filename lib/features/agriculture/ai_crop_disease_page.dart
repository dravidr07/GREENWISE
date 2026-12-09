import 'package:flutter/material.dart';

class AICropDiseasePage extends StatefulWidget {
  const AICropDiseasePage({super.key});

  @override
  State<AICropDiseasePage> createState() => _AICropDiseasePageState();
}

class _AICropDiseasePageState extends State<AICropDiseasePage> {
  String crop = 'Tomato';
  String disease = 'Early Blight';
  bool analyzed = false;

  final Map<String, Map<String, String>> diseases = {
    'Tomato': {
      'Early Blight': 'Brown spots with concentric rings on older leaves.',
      'Leaf Mold': 'Yellow patches on upper leaves and mold underneath.',
      'Healthy': 'No visible disease symptoms in this demo result.',
    },
    'Rice': {
      'Blast Disease': 'Diamond-shaped lesions may appear on rice leaves.',
      'Brown Spot': 'Brown circular spots may appear on leaves.',
      'Healthy': 'No visible disease symptoms in this demo result.',
    },
    'Chilli': {
      'Leaf Curl': 'Leaves may curl and become smaller.',
      'Anthracnose': 'Dark sunken spots may appear on fruits.',
      'Healthy': 'No visible disease symptoms in this demo result.',
    },
    'Potato': {
      'Early Blight': 'Dark spots may develop on older leaves.',
      'Late Blight': 'Water-soaked patches may develop on leaves.',
      'Healthy': 'No visible disease symptoms in this demo result.',
    },
  };

  String get advice {
    if (disease == 'Healthy') {
      return 'Continue regular crop monitoring and maintain proper irrigation.';
    }
    return 'Remove severely affected plant parts where appropriate, avoid overhead watering, maintain field hygiene and consult your local agricultural officer for a confirmed diagnosis and suitable treatment.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Crop Disease Detection'),
        backgroundColor: const Color(0xFF176B45),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.grass, size: 75, color: Color(0xFF176B45)),
            const SizedBox(height: 12),
            const Text(
              'Smart Crop Health Advisor',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select your crop and a sample condition to view the demo analysis.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 28),
            const Text(
              'Select Crop',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: crop,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.agriculture),
              ),
              items: diseases.keys.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    crop = value;
                    disease = diseases[crop]!.keys.first;
                    analyzed = false;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Sample Condition',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: disease,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.biotech),
              ),
              items: diseases[crop]!.keys.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    disease = value;
                    analyzed = false;
                  });
                }
              },
            ),
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: () {
                setState(() => analyzed = true);
              },
              icon: const Icon(Icons.analytics_outlined),
              label: const Text('Analyze Crop'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF176B45),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            if (analyzed) ...[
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
                            'Demo Analysis Result',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Text(crop, style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 5),
                      Text(
                        disease,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(height: 25),
                      const Text(
                        'Possible Symptoms',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(diseases[crop]![disease]!),
                      const SizedBox(height: 18),
                      const Text(
                        'Suggested Action',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(advice),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'DEMO MODE: This is a sample selection, not an actual image-based AI diagnosis.',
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
