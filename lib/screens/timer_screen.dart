import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

class TimerScreen extends StatefulWidget {
  final String workoutTitle;
  final int duration;

  const TimerScreen({
    super.key,
    required this.workoutTitle,
    required this.duration,
  });

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  late int _remainingTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remainingTime = widget.duration;
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime <= 0) {
        timer.cancel();
        saveWorkoutData();
        showCompletionDialog();
      } else {
        setState(() {
          _remainingTime--;
        });
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
    showStopDialog();
  }

  void showStopDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Latihan Dihentikan'),
        content: const Text('Latihan dihentikan sebelum selesai. Simpan ke riwayat?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // kembali
            },
            child: const Text('Tidak'),
          ),
          TextButton(
            onPressed: () {
              saveWorkoutData();
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Ya, Simpan'),
          ),
        ],
      ),
    );
  }

  void editDurationDialog() {
    int hours = _remainingTime ~/ 3600;
    int minutes = (_remainingTime % 3600) ~/ 60;
    int seconds = _remainingTime % 60;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Edit Durasi'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTimeField(
                initialValue: hours,
                label: 'Jam',
                onChanged: (val) => hours = val,
              ),
              _buildTimeField(
                initialValue: minutes,
                label: 'Menit',
                onChanged: (val) => minutes = val,
              ),
              _buildTimeField(
                initialValue: seconds,
                label: 'Detik',
                onChanged: (val) => seconds = val,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                final totalSeconds = (hours * 3600) + (minutes * 60) + seconds;
                if (totalSeconds > 0) {
                  setState(() {
                    _remainingTime = totalSeconds;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTimeField({
    required int initialValue,
    required String label,
    required void Function(int) onChanged,
  }) {
    final controller = TextEditingController(text: initialValue.toString());
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            onChanged: (value) {
              final parsed = int.tryParse(value) ?? 0;
              onChanged(parsed);
            },
          ),
        ],
      ),
    );
  }


  void saveWorkoutData() {
    final DatabaseReference dbRef = FirebaseDatabase.instance.ref('workouts');
    final newWorkoutRef = dbRef.push();
    newWorkoutRef.set({
      'title': widget.workoutTitle,
      'duration': widget.duration,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  void showCompletionDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Selesai!'),
        content: const Text('Latihan telah selesai dan disimpan ke riwayat.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workoutTitle),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animasi Lottie
            Lottie.asset(
              'assets/animations/workout.json',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),

            // Timer
            Text(
              formatTime(_remainingTime),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Waktu tersisa'),

            const SizedBox(height: 40),

            // Tombol Stop dan Edit
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: stopTimer,
                  icon: const Icon(Icons.stop),
                  label: const Text('Setop'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: editDurationDialog,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orangeAccent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
