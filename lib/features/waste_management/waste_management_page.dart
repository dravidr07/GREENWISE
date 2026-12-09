import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/theme/app_theme.dart';
class WasteManagementPage extends StatefulWidget {
  const WasteManagementPage({super.key});

  @override
  State<WasteManagementPage> createState() => _WasteManagementPageState();
}

class _WasteManagementPageState extends State<WasteManagementPage> {
  final CollectionReference<Map<String, dynamic>> complaintsCollection =
      FirebaseFirestore.instance.collection('complaints');
  final List<Map<String, dynamic>> reports = [
    {
      'id': 'GW001',
      'title': 'Garbage near bus stand',
      'location': 'Main Bus Stand',
      'description': 'Waste has accumulated near the bus stand.',
      'category': 'Waste Management',
      'status': 'Pending',
      'date': 'Demo report',
    },
    {
      'id': 'GW002',
      'title': 'Water supply interruption',
      'location': 'Market Street',
      'description': 'Water supply is not available in this area.',
      'category': 'Water Supply',
      'status': 'In Progress',
      'date': 'Demo report',
    },
    {
      'id': 'GW003',
      'title': 'Street light not working',
      'location': 'School Road',
      'description': 'Street light needs repair.',
      'category': 'Street Lights',
      'status': 'Resolved',
      'date': 'Demo report',
    },
  ];

  final titleController = TextEditingController();
  final locationController = TextEditingController();
  final descriptionController = TextEditingController();

  final List<Map<String, dynamic>> categories = [
    {'name': 'Waste Management', 'icon': Icons.delete_outline},
    {'name': 'Water Supply', 'icon': Icons.water_drop_outlined},
    {'name': 'Street Lights', 'icon': Icons.lightbulb_outline},
    {'name': 'Roads and Drainage', 'icon': Icons.add_road},
    {'name': 'Public Health', 'icon': Icons.health_and_safety_outlined},
    {'name': 'Other', 'icon': Icons.more_horiz},
  ];

  String selectedCategory = 'Waste Management';
  String selectedFilter = 'All';

  bool get isPanchayat =>
      ModalRoute.of(context)?.settings.arguments == 'Panchayat';

  int get pendingCount => reports.where((r) => r['status'] == 'Pending').length;

  int get progressCount =>
      reports.where((r) => r['status'] == 'In Progress').length;

  int get resolvedCount =>
      reports.where((r) => r['status'] == 'Resolved').length;

  List<Map<String, dynamic>> get filteredReports {
    if (selectedFilter == 'All') return reports;

    return reports.where((r) => r['status'] == selectedFilter).toList();
  }

  @override
  void dispose() {
    titleController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Resolved':
        return AppTheme.success;
      case 'In Progress':
        return AppTheme.warning;
      default:
        return AppTheme.danger;
    }
  }

  IconData categoryIcon(String category) {
    final item = categories.firstWhere(
      (c) => c['name'] == category,
      orElse: () => categories.last,
    );
    return item['icon'] as IconData;
  }

  String getTodayDate() {
    final now = DateTime.now();
    return '${now.day.toString().padLeft(2, '0')}/'
        '${now.month.toString().padLeft(2, '0')}/'
        '${now.year}';
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void showReportDialog() {
    titleController.clear();
    locationController.clear();
    descriptionController.clear();
    selectedCategory = 'Waste Management';

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              title: const Text(
                'Report Village Issue',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: titleController,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            labelText: 'Issue title',
                            hintText: 'Example: Damaged road',
                            prefixIcon: Icon(Icons.edit_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                              ? 'Enter an issue title'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          initialValue: selectedCategory,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Issue category',
                            prefixIcon: Icon(Icons.category_outlined),
                            border: OutlineInputBorder(),
                          ),
                          items: categories.map((category) {
                            return DropdownMenuItem<String>(
                              value: category['name'] as String,
                              child: Text(category['name'] as String),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setDialogState(() {
                                selectedCategory = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: locationController,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Village location',
                            hintText: 'Street or area name',
                            prefixIcon: Icon(Icons.location_on_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                              ? 'Enter the issue location'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: descriptionController,
                          maxLines: 3,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            labelText: 'Describe the problem',
                            hintText: 'Explain the issue...',
                            prefixIcon: Icon(Icons.description_outlined),
                            border: OutlineInputBorder(),
                            alignLabelWithHint: true,
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                              ? 'Enter a description'
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),

FilledButton.icon(
  style: FilledButton.styleFrom(
    backgroundColor: AppTheme.primaryGreen,
  ),
  onPressed: () async {

final complaintRef = complaintsCollection.doc();

final currentUser = FirebaseAuth.instance.currentUser;

if (currentUser == null) {
  showMessage('Please sign in before submitting a complaint.');
  return;
}

final complaint = <String, dynamic>{
  'id': complaintRef.id,
  'title': titleController.text.trim(),
  'location': locationController.text.trim(),
  'description': descriptionController.text.trim(),
  'category': selectedCategory,
  'status': 'Pending',
  'date': getTodayDate(),
  'createdBy': currentUser.uid,
  'createdAt': FieldValue.serverTimestamp(),
};

    try {
      // Save complaint permanently in Firestore.
      await complaintRef.set(complaint);

      if (!mounted) return;

      // Keep the current screen updated.
      setState(() {
        reports.insert(0, complaint);
        selectedFilter = 'All';
      });

      if (dialogContext.mounted) {
        Navigator.pop(dialogContext);
      }

      showMessage('Your complaint was saved successfully.');
    } catch (e) {
      if (dialogContext.mounted) {
        showMessage('Failed to submit complaint: $e');
      }
    }
  },
  icon: const Icon(Icons.send),
  label: const Text('Submit'),
),

              ],
            );
          },
        );
      },
    );
  }

  // FIXED: Updates the original complaint in the reports list.
  void updateStatus(Map<String, dynamic> report, String status) {

Future<void> updateStatus(
  Map<String, dynamic> report,
  String status,
) async {
  if (!isPanchayat) {
    showMessage('Only Panchayat officials can update complaints.');
    return;
  }

  final reportId = report['id'] as String?;

  if (reportId == null || reportId.isEmpty) {
    showMessage('Complaint ID is missing.');
    return;
  }

  try {
    await complaintsCollection.doc(reportId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;

    setState(() {
      selectedFilter = 'All';
    });

    showMessage('Complaint $reportId updated to $status.');
  } catch (e) {
    if (!mounted) return;
    showMessage('Status update failed: $e');
  }
}

  }

  @override
  Widget build(BuildContext context) {
    final role = isPanchayat ? 'Panchayat Official' : 'Villager';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isPanchayat ? 'Village Complaints' : 'My Complaints',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 6),
        ],
      ),
      floatingActionButton: isPanchayat
          ? null
          : FloatingActionButton.extended(
              onPressed: showReportDialog,
              backgroundColor: AppTheme.primaryGreen,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('Report Issue'),
            ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WelcomeCard(role: role, isPanchayat: isPanchayat),
            const SizedBox(height: 24),

            _SectionTitle(
              title: 'Complaint Overview',
              subtitle: 'Track the progress of village issues',
            ),
            const SizedBox(height: 14),

            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 360;

                return Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        title: 'Pending',
                        count: pendingCount,
                        color: AppTheme.danger,
                        icon: Icons.pending_actions,
                        compact: compact,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _StatCard(
                        title: 'In Progress',
                        count: progressCount,
                        color: AppTheme.warning,
                        icon: Icons.autorenew,
                        compact: compact,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _StatCard(
                        title: 'Resolved',
                        count: resolvedCount,
                        color: AppTheme.success,
                        icon: Icons.check_circle_outline,
                        compact: compact,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 26),

            _SectionTitle(
              title: 'Issue Categories',
              subtitle: 'Common problems you can report',
            ),
            const SizedBox(height: 14),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 68,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                return _CategoryCard(
                  title: category['name'] as String,
                  icon: category['icon'] as IconData,
                );
              },
            ),

            const SizedBox(height: 26),

            _SectionTitle(
              title: isPanchayat ? 'All Village Complaints' : 'My Complaints',
              subtitle: '${filteredReports.length} complaints displayed',
            ),
            const SizedBox(height: 14),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Pending', 'In Progress', 'Resolved'].map((
                  filter,
                ) {
                  final selected = selectedFilter == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: selected,
                      selectedColor: AppTheme.lightGreen,
                      onSelected: (_) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 14),

            if (filteredReports.isEmpty)
              const _EmptyState()
            else
              ...filteredReports.map(
                (report) => _ComplaintCard(
                  report: report,
                  isPanchayat: isPanchayat,
                  statusColor: statusColor,
                  onStatusChanged: (status) {
                    updateStatus(report, status);
                  },
                ),
              ),

            const SizedBox(height: 90),

            const Center(
              child: Text(
                'GREENWISE • Building a cleaner, greener village',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppTheme.secondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  final String role;
  final bool isPanchayat;

  const _WelcomeCard({required this.role, required this.isPanchayat});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryGreen, Color(0xFF39966A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isPanchayat
                  ? Icons.admin_panel_settings_outlined
                  : Icons.record_voice_over_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isPanchayat ? 'Village Issue Control' : 'Your Voice Matters!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isPanchayat
                ? 'Review complaints and manage village improvement activities.'
                : 'Report local problems and help make your village better.',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              'Logged in as $role',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.darkText,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: AppTheme.secondaryText, fontSize: 12),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  final IconData icon;
  final bool compact;

  const _StatCard({
    required this.title,
    required this.count,
    required this.color,
    required this.icon,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: compact ? 11 : 15, horizontal: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: color.withValues(alpha: 0.14)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 8),
          Text(
            '$count',
            style: TextStyle(
              color: color,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppTheme.secondaryText,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const _CategoryCard({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppTheme.lightGreen),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.lightGreen,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: AppTheme.primaryGreen, size: 21),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTheme.darkText,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ComplaintCard extends StatelessWidget {
  final Map<String, dynamic> report;
  final bool isPanchayat;
  final Color Function(String) statusColor;
  final ValueChanged<String> onStatusChanged;

  const _ComplaintCard({
    required this.report,
    required this.isPanchayat,
    required this.statusColor,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    final status = report['status'] as String;
    final color = statusColor(status);
    final icon = _getCategoryIcon(report['category'] as String);

    return Card(
      margin: const EdgeInsets.only(bottom: 13),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFEAF0EB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppTheme.lightGreen,
                  child: Icon(icon, color: AppTheme.primaryGreen),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report['title'] as String,
                        style: const TextStyle(
                          color: AppTheme.darkText,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        report['id'] as String,
                        style: const TextStyle(
                          color: AppTheme.secondaryText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 7,
              children: [
                _InfoItem(
                  icon: Icons.category_outlined,
                  text: report['category'] as String,
                ),
                _InfoItem(
                  icon: Icons.location_on_outlined,
                  text: report['location'] as String,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              report['description'] as String,
              style: const TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 13,
                  color: AppTheme.secondaryText,
                ),
                const SizedBox(width: 6),
                Text(
                  report['date'] as String,
                  style: const TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            if (isPanchayat) ...[
              const Divider(height: 22),
              Align(
                alignment: Alignment.centerRight,
                child: PopupMenuButton<String>(
                  tooltip: 'Update complaint status',
                  onSelected: (String status) {
                    onStatusChanged(status);
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'Pending',
                      child: Text('Mark as Pending'),
                    ),
                    PopupMenuItem(
                      value: 'In Progress',
                      child: Text('Mark as In Progress'),
                    ),
                    PopupMenuItem(
                      value: 'Resolved',
                      child: Text('Mark as Resolved'),
                    ),
                  ],
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        color: AppTheme.primaryGreen,
                        size: 17,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Update Status',
                        style: TextStyle(
                          color: AppTheme.primaryGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down, color: AppTheme.primaryGreen),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Waste Management':
        return Icons.delete_outline;
      case 'Water Supply':
        return Icons.water_drop_outlined;
      case 'Street Lights':
        return Icons.lightbulb_outline;
      case 'Roads and Drainage':
        return Icons.add_road;
      case 'Public Health':
        return Icons.health_and_safety_outlined;
      default:
        return Icons.more_horiz;
    }
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppTheme.primaryGreen),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            color: AppTheme.primaryGreen,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.lightGreen,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Icon(Icons.inbox_outlined, color: AppTheme.primaryGreen, size: 42),
          SizedBox(height: 10),
          Text(
            'No complaints found',
            style: TextStyle(
              color: AppTheme.darkText,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Try selecting another filter.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.secondaryText, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

