import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'timer_screen.dart';

class WeeklyScheduleScreen extends StatefulWidget {
  const WeeklyScheduleScreen({super.key});

  @override
  State<WeeklyScheduleScreen> createState() => _WeeklyScheduleScreenState();
}

class _WeeklyScheduleScreenState extends State<WeeklyScheduleScreen> {
  final Map<String, String?> selectedWorkouts = {
    'Senin': null,
    'Selasa': null,
    'Rabu': null,
    'Kamis': null,
    'Jumat': null,
    'Sabtu': null,
    'Minggu': null,
  };

  final List<String> workoutTypes = [
    'Cardio',
    'Strength',
    'HIIT',
    'Yoga',
    'Pilates',
    'Dance',
    'Stretching',
    'Dumbbell Fly',
    'Squat',
    'Push Up',
    'Pull Up',
    'Shoulder Press',
    'Bicep Curl',
    'Tricep Dip',
    'Lateral Raise',
    'Bench Press',
    'Lunge',
    'Deadlift',
    'Calf Raise',
    'Glute Bridge',
    'Step Up',
    'Leg Press',
    'Wall Sit',
    'Sit Up',
    'Plank',
    'Russian Twist',
    'Leg Raise',
    'Mountain Climber',
    'Bicycle Crunch',
    'Side Plank',
    'V-Up',
    'Jumping Jack',
    'High Knees',
    'Skipping Rope',
    'Burpees',
    'Jogging di Tempat',
    'Butt Kicks',
    'Sprint Pendek',
    'Toe Touch Stretch',
    'Cobra Stretch',
    'Child’s Pose',
    'Cat-Cow',
    'Neck Stretch',
    'Shoulder Stretch',
    'Hamstring Stretch',
    'Hip Flexor Stretch',
  ];


  final database = FirebaseDatabase.instance.ref();

  void startWorkout(String day) {
    final selected = selectedWorkouts[day];
    if (selected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pilih jenis latihan untuk $day terlebih dahulu!')),
      );
      return;
    }

    // Simpan ke Firebase
    final newRef = database.child('workouts').push();
    final data = {
      'title': '$day - $selected',
      'duration': 60, // default 60 detik (untuk demo, bisa ubah sesuai timer)
      'timestamp': DateTime.now().toIso8601String(),
    };
    newRef.set(data);

    // Navigasi ke timer
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TimerScreen(
          workoutTitle: '$day - $selected',
          duration: 60,
        ),
      ),
    );
  }

  Widget buildDayCard(String day) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(day, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              hint: const Text('Pilih jenis latihan'),
              value: selectedWorkouts[day],
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  selectedWorkouts[day] = value;
                });
              },
              items: workoutTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => startWorkout(day),
              child: const Text('Mulai Latihan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Latihan Mingguan')),
      body: ListView(
        children: selectedWorkouts.keys.map(buildDayCard).toList(),
      ),
    );
  }
}
