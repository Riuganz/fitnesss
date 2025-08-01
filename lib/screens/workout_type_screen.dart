import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class WorkoutTypeScreen extends StatefulWidget {
  const WorkoutTypeScreen({super.key});

  @override
  State<WorkoutTypeScreen> createState() => _WorkoutTypeScreenState();
}

class _WorkoutTypeScreenState extends State<WorkoutTypeScreen> {
  final _types = ['Cardio', 'Strength', 'Yoga', 'HIIT', 'Stretching'];
  String? _selectedDay;

  void _saveWorkout(String type) async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null || _selectedDay == null) return;

    await FirebaseDatabase.instance
        .ref('userSchedules/$userId/${_selectedDay!.toLowerCase()}')
        .set({
      'title': type,
      'duration': 30, // default duration
    });

    Navigator.pushNamed(context, '/weekly-schedule');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Jenis Latihan')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          DropdownButton<String>(
            hint: const Text('Pilih Hari'),
            value: _selectedDay,
            onChanged: (val) {
              setState(() => _selectedDay = val);
            },
            items: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday']
                .map((day) => DropdownMenuItem(
              value: day,
              child: Text(day),
            ))
                .toList(),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: _types.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(_types[index]),
                    onTap: () => _saveWorkout(_types[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
