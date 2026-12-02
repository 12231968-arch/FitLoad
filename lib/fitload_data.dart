import 'package:flutter/material.dart';

class TrainingSession {
  String sport;
  int duration;
  int _effort;
  int day;
  bool isMatch;

  TrainingSession(
      this.sport,
      this.duration,
      int effort,
      this.day, {
        this.isMatch = false,
      }) : _effort = effort;

  int get effort => _effort;

  set effort(int value) {
    if (value >= 1 && value <= 10) {
      _effort = value;
    }
  }

  int get load => duration * _effort;

  @override
  String toString() {
    return '$sport: $duration min x $_effort = $load';
  }
}

const Map<String, IconData> sportIcons = {
  'Gym': Icons.fitness_center,
  'Football': Icons.sports_soccer,
  'Running': Icons.directions_run,
  'Basketball': Icons.sports_basketball,
  'Tennis': Icons.sports_tennis,
  'Other': Icons.sports,
};

const List<String> dayNames = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

int totalLoad(List<TrainingSession> sessions) {
  int total = 0;
  for (TrainingSession session in sessions) {
    total += session.load;
  }
  return total;
}

int totalMinutes(List<TrainingSession> sessions) {
  int total = 0;
  for (TrainingSession session in sessions) {
    total += session.duration;
  }
  return total;
}

String getRisk(int load, int limit) {
  if (load >= limit) return 'High';
  if (load >= limit * 0.7) return 'Moderate';
  return 'Low';
}
