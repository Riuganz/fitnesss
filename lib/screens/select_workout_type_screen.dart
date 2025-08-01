import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SelectWorkoutTypeScreen extends StatelessWidget {
  const SelectWorkoutTypeScreen({super.key});

  void _onWorkoutSelected(BuildContext context, String type) {
    // Ganti ini jika ingin navigasi ke halaman latihan tertentu
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Jenis latihan "$type" dipilih!'),
        backgroundColor: Colors.indigo,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Pilih Jenis Latihan'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Lottie.asset(
            'assets/animations/workout.json',
            height: 220,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Pilih jenis latihan favoritmu:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _buildWorkoutButton(
                    context, 'Kekuatan', Icons.fitness_center, Colors.deepOrange),
                const SizedBox(height: 16),
                _buildWorkoutButton(
                    context, 'Fleksibilitas', Icons.self_improvement, Colors.green),
                const SizedBox(height: 16),
                _buildWorkoutButton(
                    context, 'Kardio', Icons.directions_run, Colors.redAccent),
                const SizedBox(height: 16),
                _buildWorkoutButton(
                    context, 'Latihan di Rumah', Icons.home, Colors.purple),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutButton(BuildContext context, String label, IconData icon, Color color) {
    return ElevatedButton.icon(
      onPressed: () => _onWorkoutSelected(context, label),
      icon: Icon(icon, size: 28),
      label: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          label,
          style: const TextStyle(fontSize: 18),
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 4,
        shadowColor: color.withOpacity(0.3),
      ),
    );
  }
}
