import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'workout_type_screen.dart';

class GoalSelectionScreen extends StatelessWidget {
  const GoalSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final goals = [
      {'label': 'Menurunkan Berat Badan', 'icon': Icons.local_fire_department},
      {'label': 'Meningkatkan Kekuatan', 'icon': Icons.fitness_center},
      {'label': 'Menambah Energi', 'icon': Icons.bolt},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Tujuan Latihan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: goals.map((goal) {
            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 10),
              child: ListTile(
                leading: Icon(goal['icon'] as IconData, size: 36, color: Colors.orange),
                title: Text(goal['label'] as String,
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WorkoutTypeScreen()),
                  );
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
