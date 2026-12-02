import 'package:flutter/material.dart';
import 'fitload_data.dart';

class RecoveryAdvicePage extends StatelessWidget {
  const RecoveryAdvicePage({
    required this.sessions,
    required this.weeklyLoad,
    required this.weeklyLimit,
    required this.lastWeekLoad,
    super.key,
  });

  final List<TrainingSession> sessions;
  final int weeklyLoad;
  final int weeklyLimit;
  final int lastWeekLoad;

  int hardDaysInRow() {
    List<bool> hard = List<bool>.filled(7, false);
    for (TrainingSession session in sessions) {
      if (session.effort >= 7) hard[session.day - 1] = true;
    }
    int current = 0;
    int longest = 0;
    for (bool value in hard) {
      if (value) {
        current++;
        if (current > longest) longest = current;
      } else {
        current = 0;
      }
    }
    return longest;
  }

  @override
  Widget build(BuildContext context) {
    String risk = getRisk(weeklyLoad, weeklyLimit);
    int hardDays = hardDaysInRow();
    String advice;
    if (risk == 'High' || hardDays >= 3) {
      advice = 'Your load is high. Consider a rest day or a lighter session.';
    } else if (risk == 'Moderate' || hardDays == 2) {
      advice = 'Your load is building. Keep the next session moderate.';
    } else {
      advice =
      'Your load is within the set limit. Continue gradually and include recovery.';
    }
    if (lastWeekLoad > 0 && weeklyLoad > lastWeekLoad * 1.3) {
      advice =
      '$advice Your load also increased by more than 30% from last week.';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'RECOVERY ADVICE',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF14213D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 24),
              Text(
                'Risk Level: $risk',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: risk == 'High'
                      ? Colors.red
                      : (risk == 'Moderate' ? Colors.orange : Colors.green),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Weekly Load: $weeklyLoad / $weeklyLimit',
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF14213D),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text('Hard days in a row: $hardDays',
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: Text(
                  advice,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
              const SizedBox(
                width: 300,
                child: Text(
                  'FitLoad gives general training guidance, not medical advice.',
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
