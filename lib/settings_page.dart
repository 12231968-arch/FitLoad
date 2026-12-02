import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    required this.userName,
    required this.weeklyLimit,
    required this.lastWeekLoad,
    required this.durationUnit,
    required this.onSave,
    super.key,
  });

  final String userName;
  final int weeklyLimit;
  final int lastWeekLoad;
  final String durationUnit;
  final Function(String, int, int, String) onSave;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController nameController;
  late TextEditingController limitController;
  late TextEditingController previousController;
  late String selectedUnit;
  String message = '';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.userName);
    limitController = TextEditingController(text: widget.weeklyLimit.toString());
    previousController = TextEditingController(text: widget.lastWeekLoad.toString());
    selectedUnit = widget.durationUnit;
  }

  @override
  void dispose() {
    nameController.dispose();
    limitController.dispose();
    previousController.dispose();
    super.dispose();
  }

  void saveSettings() {
    String name = nameController.text.trim();
    int? limit = int.tryParse(limitController.text.trim());
    int? previous = int.tryParse(previousController.text.trim());
    if (name.isEmpty || limit == null || limit <= 0 || previous == null || previous < 0) {
      setState(() {
        message = 'Enter a name, positive limit, and valid previous-week load.';
      });
    } else {
      widget.onSave(name, limit, previous, selectedUnit);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'SETTINGS',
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
              const SizedBox(height: 20),
              const Text('Your Name', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              SizedBox(
                width: 280,
                height: 55,
                child: TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Enter name',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Weekly Load Limit', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              SizedBox(
                width: 280,
                height: 55,
                child: TextField(
                  controller: limitController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'e.g. 3000',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Last Week Load', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              SizedBox(
                width: 280,
                height: 55,
                child: TextField(
                  controller: previousController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Enter previous load',
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text('Duration Unit', style: TextStyle(fontSize: 18)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Radio<String>(
                    value: 'Minutes',
                    groupValue: selectedUnit,
                    onChanged: (value) {
                      if (value != null) setState(() => selectedUnit = value);
                    },
                  ),
                  const Text('Minutes'),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'Hours',
                    groupValue: selectedUnit,
                    onChanged: (value) {
                      if (value != null) setState(() => selectedUnit = value);
                    },
                  ),
                  const Text('Hours'),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: 300,
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              const SizedBox(height: 6),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A896),
                  foregroundColor: Colors.white,
                ),
                onPressed: saveSettings,
                child: const Text(
                  'SAVE SETTINGS',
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
