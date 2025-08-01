import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'statistic_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref('workouts');
  List<Map<dynamic, dynamic>> workoutHistory = [];
  List<String> workoutKeys = [];

  @override
  void initState() {
    super.initState();
    fetchWorkoutHistory();
  }

  void fetchWorkoutHistory() async {
    final snapshot = await _databaseRef.get();
    if (snapshot.exists) {
      final data = snapshot.value as Map<dynamic, dynamic>;
      setState(() {
        workoutKeys = data.keys.cast<String>().toList();
        workoutHistory = data.values.cast<Map<dynamic, dynamic>>().toList();
      });
    }
  }

  void deleteWorkout(int index) async {
    final key = workoutKeys[index];
    await _databaseRef.child(key).remove();
    fetchWorkoutHistory(); // Refresh
  }

  void editWorkoutDialog(int index) {
    final controller = TextEditingController(
      text: workoutHistory[index]['duration'].toString(),
    );
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Durasi'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Durasi (detik)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              final newDuration = int.tryParse(controller.text);
              if (newDuration != null) {
                final key = workoutKeys[index];
                await _databaseRef.child(key).update({
                  'duration': newDuration,
                });
                fetchWorkoutHistory(); // Refresh
              }
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Latihan')),
      body: workoutHistory.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: workoutHistory.length,
        itemBuilder: (context, index) {
          final workout = workoutHistory[index];
          final title = workout['title'] ?? 'Tanpa Judul';
          final duration = workout['duration'] ?? 0;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              title: Text(title),
              subtitle: Text('Durasi: $duration detik'),
              leading: const Icon(Icons.fitness_center),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    editWorkoutDialog(index);
                  } else if (value == 'delete') {
                    deleteWorkout(index);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit')),
                  const PopupMenuItem(value: 'delete', child: Text('Hapus')),
                ],
              ),
              onTap: () {
                // Navigasi ke statistik dengan hari yang dipilih
                String selectedDay = title.split(' - ').first;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StatisticScreen(selectedDay: selectedDay),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
