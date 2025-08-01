import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticScreen extends StatefulWidget {
  final String? selectedDay; // parameter untuk menyorot hari tertentu

  const StatisticScreen({super.key, this.selectedDay});

  @override
  State<StatisticScreen> createState() => _StatisticScreenState();
}

class _StatisticScreenState extends State<StatisticScreen> {
  final database = FirebaseDatabase.instance.ref('workouts');
  Map<String, int> durationPerDay = {
    'Senin': 0,
    'Selasa': 0,
    'Rabu': 0,
    'Kamis': 0,
    'Jumat': 0,
    'Sabtu': 0,
    'Minggu': 0,
  };

  int? highlightedIndex;

  @override
  void initState() {
    super.initState();
    fetchWorkoutData();
  }

  void fetchWorkoutData() async {
    final snapshot = await database.get();

    if (snapshot.exists) {
      final data = snapshot.value as Map<dynamic, dynamic>;

      Map<String, int> temp = {
        'Senin': 0,
        'Selasa': 0,
        'Rabu': 0,
        'Kamis': 0,
        'Jumat': 0,
        'Sabtu': 0,
        'Minggu': 0,
      };

      data.forEach((key, value) {
        final String? title = value['title'];
        final int? duration = value['duration'];

        if (title != null && duration != null) {
          final day = title.split(' - ')[0];
          if (temp.containsKey(day)) {
            temp[day] = temp[day]! + duration;
          }
        }
      });

      // Tentukan index hari yang akan disorot
      final dayKeys = temp.keys.toList();
      int? indexToHighlight;
      if (widget.selectedDay != null) {
        indexToHighlight = dayKeys.indexOf(widget.selectedDay!);
      }

      setState(() {
        durationPerDay = temp;
        highlightedIndex = indexToHighlight;
      });
    }
  }

  List<BarChartGroupData> getBarGroups() {
    final days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

    return List.generate(days.length, (index) {
      final value = (durationPerDay[days[index]] ?? 0) / 60.0;
      final isHighlighted = index == highlightedIndex;

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: value,
            color: isHighlighted ? Colors.orange : Colors.blue,
            width: 16,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Statistik Latihan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Durasi Latihan per Hari (menit)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: BarChart(
                BarChartData(
                  barGroups: getBarGroups(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const labels = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
                          return Text(labels[value.toInt()]);
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: true),
                ),
              ),
            ),
            if (widget.selectedDay != null)
              Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Text(
                  'Menyorot hari: ${widget.selectedDay}',
                  style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
