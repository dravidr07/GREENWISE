import 'package:flutter/material.dart';

class WasteRequest {
  WasteRequest({
    required this.household,
    required this.category,
    required this.subcategory,
    required this.quantity,
    required this.address,
    this.status = 'Requested',
  });

  final String household;
  final String category;
  final String subcategory;
  final double quantity;
  final String address;
  String status;
}

class HouseholdWastePage extends StatefulWidget {
  const HouseholdWastePage({super.key});

  @override
  State<HouseholdWastePage> createState() => _HouseholdWastePageState();
}

class _HouseholdWastePageState extends State<HouseholdWastePage> {
  static final List<WasteRequest> requests = [
    WasteRequest(
      household: 'Household 001',
      category: 'Wet Waste',
      subcategory: 'Food and vegetable waste',
      quantity: 2.5,
      address: 'Main Street',
      status: 'Collected',
    ),
    WasteRequest(
      household: 'Household 002',
      category: 'Dry Waste',
      subcategory: 'Plastic and paper',
      quantity: 1.5,
      address: 'School Road',
      status: 'Requested',
    ),
    WasteRequest(
      household: 'Household 003',
      category: 'E-Waste',
      subcategory: 'Old electronic items',
      quantity: 3,
      address: 'Temple Street',
      status: 'In Progress',
    ),
  ];

  final quantityController = TextEditingController();
  final addressController = TextEditingController();

  String category = 'Wet Waste';
  String subcategory = 'Food and vegetable waste';

  bool get isPanchayat =>
      ModalRoute.of(context)?.settings.arguments == 'Panchayat';

  static const green = Color(0xFF176B45);
  static const lightGreen = Color(0xFFE8F3EB);

  final Map<String, List<String>> categories = {
    'Wet Waste': [
      'Food and vegetable waste',
      'Garden waste',
      'Other organic waste',
    ],
    'Dry Waste': ['Plastic', 'Paper and cardboard', 'Glass', 'Metal'],
    'E-Waste': ['Batteries', 'Electronic devices', 'Electrical items'],
    'Reject Waste': [
      'Sanitary waste',
      'Non-recyclable waste',
      'Other reject waste',
    ],
  };

  @override
  void dispose() {
    quantityController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void submitRequest() {
    final quantity = double.tryParse(quantityController.text.trim());
    final address = addressController.text.trim();

    if (quantity == null || quantity <= 0 || address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid quantity and household address.'),
        ),
      );
      return;
    }

    setState(() {
      requests.insert(
        0,
        WasteRequest(
          household: 'New Household',
          category: category,
          subcategory: subcategory,
          quantity: quantity,
          address: address,
        ),
      );
    });

    quantityController.clear();
    addressController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Waste collection request submitted!')),
    );
  }

  void updateStatus(WasteRequest request, String status) {
    setState(() {
      request.status = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = requests.fold<double>(
      0,
      (sum, request) => sum + request.quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isPanchayat ? 'Waste Collection Management' : 'Household Waste',
        ),
        backgroundColor: lightGreen,
        foregroundColor: green,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 20),
              _statistics(total),
              const SizedBox(height: 24),
              if (!isPanchayat) ...[
                _sectionTitle('Submit Waste Collection Request'),
                const SizedBox(height: 12),
                _villagerForm(),
                const SizedBox(height: 24),
              ],
              _sectionTitle(
                isPanchayat
                    ? 'Village Collection Requests'
                    : 'My Collection Requests',
              ),
              const SizedBox(height: 12),
              if (requests.isEmpty)
                const Text('No collection requests available.')
              else
                ...requests.map(_requestCard),
              const SizedBox(height: 24),
              _recyclingInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [green, Color(0xFF63A875)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.recycling, color: Colors.white, size: 38),
          const SizedBox(height: 12),
          Text(
            isPanchayat
                ? 'Village Waste Monitoring'
                : 'Keep Your Household Clean',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isPanchayat
                ? 'Monitor household waste and manage collection requests.'
                : 'Segregate waste correctly and request household collection.',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'GREENWISE • CIRCULAR ECONOMY',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics(double total) {
    final pending = requests.where((r) => r.status == 'Requested').length;
    final collected = requests.where((r) => r.status == 'Collected').length;

    return Row(
      children: [
        Expanded(
          child: _statCard(
            'Total Waste',
            '${total.toStringAsFixed(1)} kg',
            Icons.scale_outlined,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            'Requested',
            '$pending',
            Icons.pending_actions,
            Colors.orange,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            'Collected',
            '$collected',
            Icons.check_circle_outline,
            green,
          ),
        ),
      ],
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF183B2B),
      ),
    );
  }

  Widget _villagerForm() {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Waste Category',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: category,
              isExpanded: true,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: categories.keys.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  category = value;
                  subcategory = categories[value]!.first;
                });
              },
            ),
            const SizedBox(height: 14),
            const Text(
              'Waste Type',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: subcategory,
              isExpanded: true,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: categories[category]!.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => subcategory = value);
                }
              },
            ),
            const SizedBox(height: 14),
            TextField(
              controller: quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Waste Quantity (kg)',
                prefixIcon: Icon(Icons.scale_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: 'Household Address',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: submitRequest,
                icon: const Icon(Icons.send),
                label: const Text('Submit Collection Request'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _requestCard(WasteRequest request) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.recycling, color: green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    request.category,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                _statusBadge(request.status),
              ],
            ),
            const SizedBox(height: 10),
            Text(request.subcategory),
            const SizedBox(height: 5),
            Text('Household: ${request.household}'),
            Text('Address: ${request.address}'),
            Text('Quantity: ${request.quantity} kg'),
            if (isPanchayat) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: request.status,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Update Collection Status',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Requested',
                    child: Text('Requested'),
                  ),
                  DropdownMenuItem(
                    value: 'In Progress',
                    child: Text('In Progress'),
                  ),
                  DropdownMenuItem(
                    value: 'Collected',
                    child: Text('Collected'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) updateStatus(request, value);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    final color = status == 'Collected'
        ? Colors.green
        : status == 'In Progress'
        ? Colors.orange
        : Colors.blue;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _recyclingInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '♻ Waste Segregation Guide',
            style: TextStyle(
              color: green,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text('🟢 Wet waste → Composting and organic manure'),
          SizedBox(height: 6),
          Text('🔵 Dry waste → Recycling and reuse'),
          SizedBox(height: 6),
          Text('🔋 E-waste → Authorized e-waste collection'),
          SizedBox(height: 6),
          Text('⚫ Reject waste → Safe disposal'),
        ],
      ),
    );
  }
}
