import 'package:flutter/material.dart';
import 'fitload_data.dart';

class LogSessionPage extends StatefulWidget {
  const LogSessionPage({required this.onSave, super.key});
  final Function(TrainingSession) onSave;

  @override
  State<LogSessionPage> createState() => _LogSessionPageState();
}

class _LogSessionPageState extends State<LogSessionPage> {
  final TextEditingController durationController = TextEditingController();
  String sport = 'Gym';
  int effort = 5;
  int day = 1;
  bool isMatch = false;
  String message = '';

  @override
  void dispose() {
    durationController.dispose();
    super.dispose();
  }

  void saveSession() {
    int? duration = int.tryParse(durationController.text.trim());
    if (duration == null || duration <= 0) {
      setState(() {
        message = 'Please enter duration in minutes.';
      });
    } else {
      widget.onSave(
        TrainingSession(sport, duration, effort, day, isMatch: isMatch),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'LOG SESSION',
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
              const SizedBox(height: 16),
              const Text('Choose Sport', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 6),
              DropdownMenu<String>(
                initialSelection: sport,
                dropdownMenuEntries: sportIcons.keys
                    .map((s) => DropdownMenuEntry(value: s, label: s))
                    .toList(),
                onSelected: (value) {
                  if (value != null) setState(() => sport = value);
                },
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: 280,
                height: 55,
                child: TextField(
                  controller: durationController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Duration in minutes',
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Effort (1 = easy, 10 = very hard)',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 6),
              DropdownMenu<int>(
                initialSelection: effort,
                dropdownMenuEntries: [
                  for (int i = 1; i <= 10; i++)
                    DropdownMenuEntry(value: i, label: '$i'),
                ],
                onSelected: (value) {
                  if (value != null) setState(() => effort = value);
                },
              ),
              const SizedBox(height: 14),
              const Text('Training Day', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 6),
              DropdownMenu<int>(
                initialSelection: day,
                dropdownMenuEntries: [
                  for (int i = 0; i < dayNames.length; i++)
                    DropdownMenuEntry(value: i + 1, label: dayNames[i]),
                ],
                onSelected: (value) {
                  if (value != null) setState(() => day = value);
                },
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 290,
                child: CheckboxListTile(
                  title: const Text('Competition / Match Day'),
                  value: isMatch,
                  activeColor: const Color(0xFF00A896),
                  onChanged: (value) {
                    setState(() {
                      isMatch = value ?? false;
                    });
                  },
                ),
              ),
              Text(
                message,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A896),
                  foregroundColor: Colors.white,
                ),
                onPressed: saveSession,
                child: const Text(
                  'SAVE SESSION',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
