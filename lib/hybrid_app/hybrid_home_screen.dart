import 'package:flutter/material.dart';
import '../sqlite/notes_list_screen.dart';
import 'settings_screen.dart';

class HybridHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hybrid Storage App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/notes'), child: const Text('Open Notes (SQLite)')),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/settings'), child: const Text('Settings (SharedPreferences)')),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/file'), child: const Text('File Storage Demo')),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/username'), child: const Text('Username Demo')),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/counter'), child: const Text('Counter Demo')),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/theme'), child: const Text('Theme Toggle Demo')),
          ],
        ),
      ),
    );
  }
}
