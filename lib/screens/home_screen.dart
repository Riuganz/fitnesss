import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lottie/lottie.dart';
import 'weekly_schedule_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import 'workout_type_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitLife App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
            tooltip: 'Keluar',
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Lottie.asset(
              'assets/animations/workout.json',
              width: 250,
              repeat: true,
            ),
            const SizedBox(height: 20),
            Text(
              'Halo, ${user?.email ?? "Pengguna"}!',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                _menuButton(
                  context,
                  icon: Icons.fitness_center,
                  label: 'Mulai Latihan',
                  route: const WorkoutTypeScreen(),
                ),
                _menuButton(
                  context,
                  icon: Icons.calendar_today,
                  label: 'Jadwal Mingguan',
                  route: const WeeklyScheduleScreen(),
                ),
                _menuButton(
                  context,
                  icon: Icons.history,
                  label: 'Riwayat Latihan',
                  route: const HistoryScreen(),
                ),
                _menuButton(
                  context,
                  icon: Icons.person,
                  label: 'Profil',
                  route: const ProfileScreen(),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context,
      {required IconData icon,
        required String label,
        required Widget route}) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => route),
        );
      },
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: Colors.blue.shade800),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
