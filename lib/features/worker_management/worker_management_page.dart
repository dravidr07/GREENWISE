import 'package:flutter/material.dart';

class VillageWorker {
  VillageWorker({
    required this.name,
    required this.role,
    required this.area,
    this.present = true,
  });

  final String name;
  final String role;
  final String area;
  bool present;
}

class WorkerTask {
  WorkerTask({
    required this.title,
    required this.description,
    required this.location,
    required this.worker,
    this.status = 'Assigned',
  });

  final String title;
  final String description;
  final String location;
  final String worker;
  String status;
}

class WorkerManagementPage extends StatefulWidget {
  const WorkerManagementPage({super.key});

  @override
  State<WorkerManagementPage> createState() => _WorkerManagementPageState();
}

class _WorkerManagementPageState extends State<WorkerManagementPage> {
  static const Color green = Color(0xFF176B45);
  static const Color lightGreen = Color(0xFFE8F3EB);

  bool get isPanchayat =>
      ModalRoute.of(context)?.settings.arguments == 'Panchayat';

  final List<VillageWorker> workers = [
    VillageWorker(
      name: 'Ramesh Kumar',
      role: 'Sanitation Worker',
      area: 'Main Street',
    ),
    VillageWorker(name: 'Suresh', role: 'Waste Collector', area: 'School Road'),
    VillageWorker(
      name: 'Karthik',
      role: 'Street Cleaner',
      area: 'Temple Street',
      present: false,
    ),
    VillageWorker(
      name: 'Murugan',
      role: 'Garden Maintenance',
      area: 'Park Area',
    ),
  ];

  final List<WorkerTask> tasks = [
    WorkerTask(
      title: 'Street Cleaning',
      description: 'Clean the main street and remove roadside waste.',
      location: 'Main Street',
      worker: 'Ramesh Kumar',
      status: 'In Progress',
    ),
    WorkerTask(
      title: 'Waste Collection',
      description: 'Collect segregated household waste.',
      location: 'School Road',
      worker: 'Suresh',
    ),
    WorkerTask(
      title: 'Public Garden Maintenance',
      description: 'Water plants and maintain the public garden.',
      location: 'Park Area',
      worker: 'Murugan',
      status: 'Completed',
    ),
  ];

  bool attendanceMarked = false;

  int get completedTasks =>
      tasks.where((task) => task.status == 'Completed').length;

  int get pendingTasks =>
      tasks.where((task) => task.status == 'Assigned').length;

  int get presentWorkers => workers.where((worker) => worker.present).length;

  void updateTask(WorkerTask task, String status) {
    setState(() {
      task.status = status;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Task updated to $status')));
  }

  void markAttendance() {
    setState(() {
      attendanceMarked = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Attendance marked successfully!')),
    );
  }

  void toggleAttendance(VillageWorker worker, bool value) {
    setState(() {
      worker.present = value;
    });
  }

  void assignTask() {
    String selectedWorker = workers.first.name;
    final titleController = TextEditingController();
    final locationController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, refreshDialog) {
            return AlertDialog(
              title: const Text('Assign New Task'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Task Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Task Description',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(
                        labelText: 'Work Location',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedWorker,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Assign Worker',
                        border: OutlineInputBorder(),
                      ),
                      items: workers.map((worker) {
                        return DropdownMenuItem(
                          value: worker.name,
                          child: Text(worker.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          refreshDialog(() {
                            selectedWorker = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        locationController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Enter task name and location.'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      tasks.insert(
                        0,
                        WorkerTask(
                          title: titleController.text.trim(),
                          description: descriptionController.text.trim(),
                          location: locationController.text.trim(),
                          worker: selectedWorker,
                        ),
                      );
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Assign Task'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      titleController.dispose();
      locationController.dispose();
      descriptionController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isPanchayat ? 'Worker Management' : 'My Work Dashboard'),
        backgroundColor: lightGreen,
        foregroundColor: green,
      ),
      floatingActionButton: isPanchayat
          ? FloatingActionButton.extended(
              onPressed: assignTask,
              backgroundColor: green,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: const Text('Assign Task'),
            )
          : null,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 20),
              _statistics(),
              const SizedBox(height: 24),
              if (isPanchayat) ...[
                _sectionTitle('Village Workers'),
                const SizedBox(height: 12),
                ...workers.map(_workerCard),
                const SizedBox(height: 20),
                _sectionTitle('All Assigned Tasks'),
              ] else ...[
                _attendanceCard(),
                const SizedBox(height: 22),
                _sectionTitle('My Assigned Tasks'),
              ],
              const SizedBox(height: 12),
              ...tasks
                  .where((task) => isPanchayat || task.worker == 'Ramesh Kumar')
                  .map(_taskCard),
              const SizedBox(height: 90),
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
          const Icon(Icons.engineering_outlined, color: Colors.white, size: 40),
          const SizedBox(height: 12),
          Text(
            isPanchayat
                ? 'Village Workforce Management'
                : 'Welcome, Ramesh Kumar',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isPanchayat
                ? 'Assign duties, monitor attendance and track village work.'
                : 'View your duties, update task progress and mark attendance.',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'GREENWISE • WORKFORCE MANAGEMENT',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.7,
      children: [
        _statCard(
          'Total Workers',
          '${workers.length}',
          Icons.groups_outlined,
          Colors.blue,
        ),
        _statCard(
          'Present Workers',
          '$presentWorkers',
          Icons.person_pin_circle_outlined,
          green,
        ),
        _statCard(
          'Pending Tasks',
          '$pendingTasks',
          Icons.pending_actions,
          Colors.orange,
        ),
        _statCard(
          'Completed Tasks',
          '$completedTasks',
          Icons.task_alt,
          Colors.teal,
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
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(title, maxLines: 2, style: const TextStyle(fontSize: 11)),
              ],
            ),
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

  Widget _workerCard(VillageWorker worker) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: lightGreen,
          child: const Icon(Icons.person, color: green),
        ),
        title: Text(
          worker.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${worker.role}\n${worker.area}'),
        isThreeLine: true,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              worker.present ? 'Present' : 'Absent',
              style: TextStyle(
                color: worker.present ? green : Colors.red,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            Switch(
              value: worker.present,
              activeThumbColor: green,
              onChanged: (value) => toggleAttendance(worker, value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _attendanceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.fact_check_outlined, color: green, size: 32),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Attendance',
                  style: TextStyle(fontWeight: FontWeight.bold, color: green),
                ),
                SizedBox(height: 4),
                Text(
                  'Mark your attendance for today.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: attendanceMarked ? null : markAttendance,
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
            ),
            child: Text(attendanceMarked ? 'Marked' : 'Mark'),
          ),
        ],
      ),
    );
  }

  Widget _taskCard(WorkerTask task) {
    final statusColor = task.status == 'Completed'
        ? Colors.green
        : task.status == 'In Progress'
        ? Colors.orange
        : Colors.blue;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.assignment_outlined, color: green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    task.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    task.status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(task.description, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            Text('Location: ${task.location}'),
            Text('Assigned to: ${task.worker}'),
            const SizedBox(height: 12),
            if (!isPanchayat && task.worker == 'Ramesh Kumar')
              DropdownButtonFormField<String>(
                initialValue: task.status,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Update Task Status',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Assigned', child: Text('Assigned')),
                  DropdownMenuItem(
                    value: 'In Progress',
                    child: Text('In Progress'),
                  ),
                  DropdownMenuItem(
                    value: 'Completed',
                    child: Text('Completed'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    updateTask(task, value);
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}
