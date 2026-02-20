import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/prayer_request.dart';
import '../ui/app_theme.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  List<PrayerRequest> prayerRequests = [];
  List<String> filteredStatus = ['active'];

  @override
  void initState() {
    super.initState();
    _loadPrayerRequests();
  }

  void _loadPrayerRequests() {
    prayerRequests = [
      PrayerRequest(
        id: '1',
        title: 'Healing for John\'s Family',
        description:
            'Please pray for John\'s family who is going through a health crisis.',
        submittedBy: 'Anonymous',
        submittedDate: DateTime.now().subtract(const Duration(days: 3)),
        prayerUsers: ['user1', 'user2', 'user3'],
        isPublic: true,
      ),
      PrayerRequest(
        id: '2',
        title: 'Job Opportunity',
        description:
            'Praying for guidance in a job search and the right opportunity.',
        submittedBy: 'Sarah',
        submittedDate: DateTime.now().subtract(const Duration(days: 5)),
        prayerUsers: ['user1', 'user5'],
        isPublic: true,
      ),
      PrayerRequest(
        id: '3',
        title: 'Strength During Difficult Times',
        description: 'Please pray for strength and peace during personal trials.',
        submittedBy: 'Michael',
        submittedDate: DateTime.now().subtract(const Duration(days: 7)),
        prayerUsers: ['user3', 'user4', 'user6', 'user7'],
        isPublic: true,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prayer Requests'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filter Chips
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Active'),
                  selected: filteredStatus.contains('active'),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        filteredStatus.add('active');
                      } else {
                        filteredStatus.remove('active');
                      }
                    });
                  },
                ),
                FilterChip(
                  label: const Text('Answered'),
                  selected: filteredStatus.contains('answered'),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        filteredStatus.add('answered');
                      } else {
                        filteredStatus.remove('answered');
                      }
                    });
                  },
                ),
              ],
            ),
          ),

          // Prayer Requests List
          Expanded(
            child: prayerRequests.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_outline,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        const Text('No prayer requests yet'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: prayerRequests.length,
                    itemBuilder: (context, index) {
                      final prayer = prayerRequests[index];
                      return _buildPrayerCard(prayer);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showSubmitPrayerDialog(),
        tooltip: 'Submit Prayer Request',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPrayerCard(PrayerRequest prayer) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title and Status
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    prayer.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    prayer.status.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Description
            Text(
              prayer.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 12),

            // Submitted By and Date
            Row(
              children: [
                Icon(
                  Icons.person,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 6),
                Text(
                  'by ${prayer.submittedBy}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 6),
                Text(
                  _formatDate(prayer.submittedDate),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Prayer Count
            Row(
              children: [
                Icon(
                  Icons.favorite,
                  size: 16,
                  color: Colors.red.shade400,
                ),
                const SizedBox(width: 6),
                Text(
                  '${prayer.prayerUsers.length} people praying',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Thank you for praying with us'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade700,
                ),
                child: const Text('Join in Prayer'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.month}/${date.day}/${date.year}';
  }

  void _showSubmitPrayerDialog() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final nameController = TextEditingController();
    bool isPublic = true;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Submit Prayer Request'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Prayer Request Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Prayer Details',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Your Name (or Anonymous)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty &&
                  descriptionController.text.isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Prayer request submitted successfully'),
                  ),
                );
              }
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
