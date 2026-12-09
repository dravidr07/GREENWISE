import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  final List<Map<String, dynamic>> activities = [
    {
      'title': 'Village Cleanliness Drive',
      'location': 'Main Street',
      'date': 'Saturday, 7:00 AM',
      'icon': Icons.cleaning_services,
      'volunteers': 18,
      'joined': false,
    },
    {
      'title': 'Tree Planting Campaign',
      'location': 'Government School',
      'date': 'Sunday, 8:00 AM',
      'icon': Icons.park,
      'volunteers': 25,
      'joined': false,
    },
    {
      'title': 'Plastic-Free Village Awareness',
      'location': 'Village Community Hall',
      'date': 'Monday, 10:00 AM',
      'icon': Icons.recycling,
      'volunteers': 12,
      'joined': false,
    },
  ];

  final List<Map<String, String>> announcements = [
    {
      'title': 'Weekly Cleanliness Campaign',
      'description': 'Residents are encouraged to participate in the village cleaning drive.',
    },
    {
      'title': 'Save Water Initiative',
      'description':
          'Help reduce water wastage and keep our village water sources clean.',
    },
  ];

  final TextEditingController suggestionController = TextEditingController();

  final List<String> suggestions = [];

  int get joinedCount =>
      activities.where((activity) => activity['joined'] == true).length;

  int get totalVolunteers => activities.fold(
    0,
    (total, activity) => total + (activity['volunteers'] as int),
  );

  void joinActivity(int index) {
    setState(() {
      final joined = activities[index]['joined'] as bool;

      activities[index]['joined'] = !joined;
      activities[index]['volunteers'] =
          (activities[index]['volunteers'] as int) + (joined ? -1 : 1);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          activities[index]['joined']
              ? 'You joined the activity!'
              : 'You left the activity.',
        ),
      ),
    );
  }

  void submitSuggestion(BuildContext dialogContext) {
    final suggestion = suggestionController.text.trim();

    if (suggestion.isEmpty) return;

    setState(() {
      suggestions.add(suggestion);
    });

    suggestionController.clear();
    Navigator.pop(dialogContext);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your suggestion has been submitted!')),
    );
  }

  void showSuggestionDialog() {
    suggestionController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Village Improvement Suggestion'),
        content: TextField(
          controller: suggestionController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Share your idea for improving the village...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              suggestionController.clear();
              Navigator.pop(dialogContext);
            },
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => submitSuggestion(dialogContext),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    suggestionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Community',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: showSuggestionDialog,
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: 'Share suggestion',
          ),
        ],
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
                  Icon(Icons.groups, color: Colors.white, size: 40),
                  SizedBox(height: 14),
                  Text(
                    'Together for a Greener Village!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Share ideas, volunteer and make a positive difference '
                    'in your community.',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Demonstration data notice
            Container(
              width: double.infinity,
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
                      'Demonstration data only. Changes are stored locally '
                      'in this prototype.',
                      style: TextStyle(color: AppTheme.darkText, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // Community statistics
            const Text(
              'Community Overview',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _CommunityStat(
                    title: 'Activities',
                    value: activities.length.toString(),
                    icon: Icons.event,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _CommunityStat(
                    title: 'Joined',
                    value: joinedCount.toString(),
                    icon: Icons.volunteer_activism,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _CommunityStat(
                    title: 'Ideas',
                    value: suggestions.length.toString(),
                    icon: Icons.lightbulb_outline,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            // Announcements
            const Text(
              'Community Announcements',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 12),

            ...announcements.map(
              (announcement) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.lightGreen,
                    child: Icon(
                      Icons.campaign_outlined,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  title: Text(
                    announcement['title']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(announcement['description']!),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // Volunteer activities heading
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                const Text(
                  'Volunteer Activities',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkText,
                  ),
                ),
                Text(
                  '${activities.length} activities',
                  style: const TextStyle(
                    color: AppTheme.primaryGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            ...List.generate(activities.length, (index) {
              final activity = activities[index];
              final joined = activity['joined'] as bool;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTheme.lightGreen,
                            child: Icon(
                              activity['icon'] as IconData,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              activity['title'] as String,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppTheme.darkText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _ActivityDetail(
                        icon: Icons.location_on_outlined,
                        text: activity['location'] as String,
                      ),
                      const SizedBox(height: 8),
                      _ActivityDetail(
                        icon: Icons.calendar_month_outlined,
                        text: activity['date'] as String,
                      ),
                      const SizedBox(height: 8),
                      _ActivityDetail(
                        icon: Icons.people_outline,
                        text: '${activity['volunteers']} volunteers',
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => joinActivity(index),
                          icon: Icon(
                            joined ? Icons.logout : Icons.volunteer_activism,
                          ),
                          label: Text(
                            joined ? 'Leave Activity' : 'Join Activity',
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: joined
                                ? AppTheme.warning
                                : AppTheme.primaryGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 22),

            // Village suggestions heading
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Village Suggestions',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: showSuggestionDialog,
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: AppTheme.primaryGreen,
                  ),
                  tooltip: 'Add suggestion',
                ),
              ],
            ),

            if (suggestions.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        color: AppTheme.primaryGreen,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'No suggestions yet. Be the first to share '
                          'an idea for village improvement!',
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...suggestions.map(
                (suggestion) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(
                      Icons.lightbulb_outline,
                      color: AppTheme.primaryGreen,
                    ),
                    title: Text(suggestion),
                  ),
                ),
              ),

            const SizedBox(height: 24),

            const Center(
              child: Text(
                'GREENWISE • Building a Sustainable Community',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.secondaryText, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommunityStat extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _CommunityStat({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppTheme.primaryGreen, size: 25),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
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
    );
  }
}

class _ActivityDetail extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ActivityDetail({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.secondaryText),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppTheme.secondaryText, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
