import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AuthorityDashboardPage extends StatefulWidget {
  const AuthorityDashboardPage({super.key});

  @override
  State<AuthorityDashboardPage> createState() => _AuthorityDashboardPageState();
}

class _AuthorityDashboardPageState extends State<AuthorityDashboardPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, String>> issues = [
    {
      'title': 'Garbage near bus stand',
      'location': 'Main Bus Stand',
      'category': 'Waste Management',
      'status': 'Pending',
      'worker': 'Not Assigned',
    },
    {
      'title': 'Overflowing waste bin',
      'location': 'Market Street',
      'category': 'Waste Management',
      'status': 'In Progress',
      'worker': 'Sanitation Team',
    },
    {
      'title': 'Plastic waste on roadside',
      'location': 'School Road',
      'category': 'Roadside Cleaning',
      'status': 'Resolved',
      'worker': 'Cleaning Team',
    },
    {
      'title': 'Drainage blockage',
      'location': 'North Street',
      'category': 'Drainage',
      'status': 'Pending',
      'worker': 'Not Assigned',
    },
  ];

  int get pending => issues.where((e) => e['status'] == 'Pending').length;

  int get progress => issues.where((e) => e['status'] == 'In Progress').length;

  int get resolved => issues.where((e) => e['status'] == 'Resolved').length;

  List<Map<String, String>> get filteredIssues {
    final query = searchController.text.toLowerCase();

    return issues.where((issue) {
      final matchesFilter =
          selectedFilter == 'All' || issue['status'] == selectedFilter;

      final matchesSearch =
          issue['title']!.toLowerCase().contains(query) ||
          issue['location']!.toLowerCase().contains(query) ||
          issue['category']!.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void updateStatus(int index, String status) {
    setState(() {
      issues[index]['status'] = status;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Issue status updated to $status')));
  }

  void assignWorker(int index, String worker) {
    setState(() {
      issues[index]['worker'] = worker;

      if (issues[index]['status'] == 'Pending') {
        issues[index]['status'] = 'In Progress';
      }
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$worker assigned successfully')));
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Authority Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _welcomeBanner(),

            const SizedBox(height: 22),

            const Text(
              'Administration Overview',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),

            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
              children: [
                _StatCard(
                  title: 'Total Reports',
                  count: issues.length.toString(),
                  icon: Icons.assignment_outlined,
                  color: Colors.blue,
                ),
                _StatCard(
                  title: 'Pending',
                  count: pending.toString(),
                  icon: Icons.pending_actions,
                  color: AppTheme.danger,
                ),
                _StatCard(
                  title: 'In Progress',
                  count: progress.toString(),
                  icon: Icons.engineering_outlined,
                  color: AppTheme.warning,
                ),
                _StatCard(
                  title: 'Resolved',
                  count: resolved.toString(),
                  icon: Icons.task_alt,
                  color: AppTheme.success,
                ),
              ],
            ),

            const SizedBox(height: 26),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    'Village Issue Management',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
                Text(
                  '${filteredIssues.length} reports',
                  style: const TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search complaints...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    setState(() {});
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 12),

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
                        setState(() => selectedFilter = filter);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            if (filteredIssues.isEmpty)
              _emptyState()
            else
              ...filteredIssues.map((issue) {
                final index = issues.indexOf(issue);
                return _issueCard(issue, index);
              }),

            const SizedBox(height: 24),

            const Text(
              'Authority Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: const ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppTheme.lightGreen,
                  child: Icon(
                    Icons.location_city,
                    color: AppTheme.primaryGreen,
                  ),
                ),
                title: Text(
                  'GREENWISE Village Portal',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('Village monitoring and administration'),
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Demonstration data only. Complaint records and '
                'updates are stored locally in this prototype. '
                'They are not synchronized with Villager accounts.',
                style: TextStyle(
                  color: AppTheme.secondaryText,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _welcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryGreen, AppTheme.leafGreen],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.admin_panel_settings_outlined,
            color: Colors.white,
            size: 38,
          ),
          SizedBox(height: 12),
          Text(
            'Village Administration',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Monitor village complaints, assign teams and '
            'track development activities from one place.',
            style: TextStyle(color: Colors.white, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _issueCard(Map<String, String> issue, int index) {
    final status = issue['status']!;
    final color = statusColor(status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    issue['title']!,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  tooltip: 'Update status',
                  onSelected: (value) => updateStatus(index, value),
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'Pending', child: Text('Pending')),
                    PopupMenuItem(
                      value: 'In Progress',
                      child: Text('In Progress'),
                    ),
                    PopupMenuItem(value: 'Resolved', child: Text('Resolved')),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            _detailRow(Icons.location_on_outlined, issue['location']!),

            const SizedBox(height: 5),

            _detailRow(Icons.category_outlined, issue['category']!),

            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.groups_outlined,
                  size: 17,
                  color: AppTheme.secondaryText,
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    issue['worker']!,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.secondaryText,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => showAssignDialog(index),
                icon: const Icon(Icons.person_add_alt_1),
                label: const Text('Assign / Change Team'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 17, color: AppTheme.secondaryText),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: AppTheme.secondaryText, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      child: const Column(
        children: [
          Icon(Icons.search_off, size: 42, color: AppTheme.secondaryText),
          SizedBox(height: 10),
          Text(
            'No complaints found',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.darkText,
            ),
          ),
          SizedBox(height: 5),
          Text(
            'Try another search or status filter.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.secondaryText),
          ),
        ],
      ),
    );
  }

  void showAssignDialog(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Assign Work Team'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Select a team to handle this issue.'),
              const SizedBox(height: 12),
              ...['Sanitation Team', 'Cleaning Team', 'Village Volunteer'].map(
                (worker) => ListTile(
                  leading: const Icon(
                    Icons.groups_outlined,
                    color: AppTheme.primaryGreen,
                  ),
                  title: Text(worker),
                  onTap: () {
                    assignWorker(index, worker);
                    Navigator.pop(dialogContext);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String count;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(icon, color: color, size: 27),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.secondaryText,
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
}
