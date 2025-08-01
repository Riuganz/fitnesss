import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StatChart extends StatefulWidget {
  const StatChart({super.key});

  @override
  State<StatChart> createState() => _StatChartState();
}

class _StatChartState extends State<StatChart> {
  List<int> weeklyData = List.filled(7, 0); // 7 hari

  @override
  void initState() {
    super.initState();
    fetchWorkoutData();
  }

  Future<void> fetchWorkoutData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));

    final snapshot = await FirebaseFirestore.instance
        .collection('workout_history')
        .where('uid', isEqualTo: user.uid)
        .where('timestamp', isGreaterThanOrEqualTo: startOfWeek)
        .get();

    List<int> data = List.filled(7, 0);

    for (var doc in snapshot.docs) {
      final day = (doc.data()['day'] ?? 1) - 1; // 0 = Senin
      if (day >= 0 && day < 7) {
        data[day]++;
      }
    }

    setState(() {
      weeklyData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: BarChart(
        BarChartData(
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
                  return Text(days[value.toInt()]);
                },
              ),
            ),
          ),
          barGroups: List.generate(7, (index) {
            return BarChartGroupData(
              x: index,
              barRods: [BarChartRodData(toY: weeklyData[index].toDouble(), color: Colors.blue)],
            );
          }),
        ),
      ),
    );
  }
}
