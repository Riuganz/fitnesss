import 'package:flutter/material.dart';
import 'timer_screen.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  final Map<String, int> durations = const {
    'Cardio': 60,
    'Strength': 90,
    'Yoga': 75,
    'HIIT': 45,
    'Stretching': 50,
  };

  @override
  Widget build(BuildContext context) {
    final List<String> workoutTypes = durations.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Jenis Latihan'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: workoutTypes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final workoutType = workoutTypes[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TimerScreen(
                      workoutTitle: workoutType,
                      duration: durations[workoutType]!,
                    ),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                color: Colors.lightBlue.shade100,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    workoutType,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
