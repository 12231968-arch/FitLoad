import 'package:flutter/material.dart';
import 'fitload_data.dart';
import 'log_session.dart';
import 'weekly_summary.dart';
import 'recovery_advice.dart';
import 'settings_page.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
    super.key,
  });

  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<TrainingSession> sessions = [];
  String userName = 'Athlete';
  int weeklyLimit = 3000;
  int lastWeekLoad = 0;
  String durationUnit = 'Minutes';

  int get load => totalLoad(sessions);
  String get risk => getRisk(load, weeklyLimit);

  void addSession(TrainingSession session) {
    setState(() {
      sessions.add(session);
    });
  }

  void openLog() {
    Navigator.of(context).push(
      MaterialPageRoute(
          builder: (context) => LogSessionPage(onSave: addSession)),
    );
  }

  void openSummary() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => WeeklySummaryPage(
          sessions: sessions,
          weeklyLimit: weeklyLimit,
          lastWeekLoad: lastWeekLoad,
          durationUnit: durationUnit,
        ),
      ),
    );
  }

  void openRecovery() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => RecoveryAdvicePage(
          sessions: sessions,
          weeklyLoad: load,
          weeklyLimit: weeklyLimit,
          lastWeekLoad: lastWeekLoad,
        ),
      ),
    );
  }

  void openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SettingsPage(
          userName: userName,
          weeklyLimit: weeklyLimit,
          lastWeekLoad: lastWeekLoad,
          durationUnit: durationUnit,
          onSave: (name, limit, previous, unit) {
            setState(() {
              userName = name;
              weeklyLimit = limit;
              lastWeekLoad = previous;
              durationUnit = unit;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color riskColor = risk == 'High'
        ? Colors.red
        : (risk == 'Moderate' ? Colors.orange : Colors.green);
    double progress =
    weeklyLimit > 0 ? (load / weeklyLimit).clamp(0.0, 1.0) : 0.0;
    int mins = totalMinutes(sessions);
    String timeDisplay =
    durationUnit == 'Hours' ? (mins / 60).toStringAsFixed(1) : '$mins';

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'FITLOAD',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF14213D),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 16),
              Image.network(
                'https://img.icons8.com/color/96/dumbbell.png',
                width: 54,
                height: 54,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.fitness_center,
                  size: 48,
                  color: Color(0xFF14213D),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'YOUR TRAINING,',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF00A896),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const Text(
                'YOUR PROGRESS',
                style: TextStyle(
                  fontSize: 25,
                  color: Color(0xFF14213D),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Train smart, $userName!',
                style: const TextStyle(fontSize: 18, color: Color(0xFF475569)),
              ),
              const SizedBox(height: 16),
              Container(
                width: 320,
                padding: const EdgeInsets.all(18),
                color: const Color(0xFF14213D),
                child: Column(
                  children: [
                    const Text(
                      'WEEKLY TRAINING LOAD',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: 130,
                      height: 130,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 130,
                            height: 130,
                            child: CircularProgressIndicator(
                              value: progress,
                              strokeWidth: 12,
                              backgroundColor: Colors.white24,
                              color: riskColor,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '$load',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'of $weeklyLimit',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      color: riskColor,
                      child: Text(
                        'RISK: ${risk.toUpperCase()}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 155,
                    padding: const EdgeInsets.all(14),
                    color: const Color(0xFF00A896),
                    child: Column(
                      children: [
                        const Icon(Icons.fitness_center,
                            color: Colors.white, size: 28),
                        Text(
                          '${sessions.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'SESSIONS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 155,
                    padding: const EdgeInsets.all(14),
                    color: const Color(0xFFFCA311),
                    child: Column(
                      children: [
                        const Icon(Icons.timer,
                            color: Color(0xFF14213D), size: 28),
                        Text(
                          timeDisplay,
                          style: const TextStyle(
                            color: Color(0xFF14213D),
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          durationUnit.toUpperCase(),
                          style: const TextStyle(
                            color: Color(0xFF14213D),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ActionButton(
                text: 'LOG A SESSION',
                icon: Icons.add_circle,
                color: const Color(0xFF00A896),
                onPressed: openLog,
              ),
              const SizedBox(height: 9),
              ActionButton(
                text: 'WEEKLY SUMMARY',
                icon: Icons.bar_chart,
                color: const Color(0xFF2864C5),
                onPressed: openSummary,
              ),
              const SizedBox(height: 9),
              ActionButton(
                text: 'RECOVERY ADVICE',
                icon: Icons.favorite,
                color: const Color(0xFFE76F51),
                onPressed: openRecovery,
              ),
              const SizedBox(height: 9),
              ActionButton(
                text: 'SETTINGS',
                icon: Icons.settings,
                color: const Color(0xFF475569),
                onPressed: openSettings,
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }
}
