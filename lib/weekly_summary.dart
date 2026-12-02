import 'package:flutter/material.dart';
import 'fitload_data.dart';

class WeeklySummaryPage extends StatelessWidget {
  const WeeklySummaryPage({
    required this.sessions,
    required this.weeklyLimit,
    required this.lastWeekLoad,
    required this.durationUnit,
    super.key,
  });

  final List<TrainingSession> sessions;
  final int weeklyLimit;
  final int lastWeekLoad;
  final String durationUnit;

  @override
  Widget build(BuildContext context) {
    List<int> daily = List<int>.filled(7, 0);
    for (TrainingSession session in sessions) {
      daily[session.day - 1] += session.load;
    }

    int maxDaily = 1;
    for (int value in daily) {
      if (value > maxDaily) maxDaily = value;
    }

    String change = '';
    if (lastWeekLoad > 0 && totalLoad(sessions) > lastWeekLoad * 1.3) {
      change = 'Warning: weekly load increased by more than 30%.';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'WEEKLY SUMMARY',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF14213D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Total Load: ${totalLoad(sessions)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00A896),
              ),
            ),
            Text('Weekly Limit: $weeklyLimit', style: const TextStyle(fontSize: 16)),
            if (change.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                change,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFFE76F51),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 14),
            const Text(
              'Daily Training Load',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            for (int i = 0; i < 7; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    SizedBox(
                      width: 90,
                      child: Text(dayNames[i], style: const TextStyle(fontSize: 14)),
                    ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: daily[i] == 0 ? 0 : daily[i] / maxDaily,
                        minHeight: 12,
                        backgroundColor: Colors.grey.shade300,
                        color: const Color(0xFF2864C5),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 45,
                      child: Text(
                        '${daily[i]}',
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Text(
              'Sessions Logged (${sessions.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            sessions.isEmpty
                ? const Text('No sessions logged yet.')
                : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                TrainingSession s = sessions[index];
                String durText = durationUnit == 'Hours'
                    ? '${(s.duration / 60).toStringAsFixed(1)} hr'
                    : '${s.duration} min';
                return Card(
                  child: ListTile(
                    leading: Icon(
                      sportIcons[s.sport] ?? Icons.sports,
                      color: const Color(0xFF14213D),
                    ),
                    title: Text(
                      '${s.sport} (${dayNames[s.day - 1]})${s.isMatch ? ' • Match' : ''}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('$durText  •  Effort: ${s.effort}/10'),
                    trailing: Text(
                      '${s.load} pts',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00A896),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
