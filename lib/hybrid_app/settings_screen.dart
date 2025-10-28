import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDark = false;
  double fontSize = 16;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isDark = prefs.getBool('isDark') ?? false;
      fontSize = prefs.getDouble('fontSize') ?? 16;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', isDark);
    await prefs.setDouble('fontSize', fontSize);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: isDark,
              onChanged: (val) {
                setState(() => isDark = val);
                _saveSettings();
              },
            ),
            const SizedBox(height: 20),
            Text('Font Size: ${fontSize.toStringAsFixed(0)}'),
            Slider(
              value: fontSize,
              min: 12,
              max: 30,
              onChanged: (val) {
                setState(() => fontSize = val);
                _saveSettings();
              },
            ),
          ],
        ),
      ),
    );
  }
}
