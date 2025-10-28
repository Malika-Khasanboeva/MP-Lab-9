import 'package:flutter/material.dart';
import 'shared_prefs/username_screen.dart';
import 'shared_prefs/counter_screen.dart';
import 'shared_prefs/theme_toggle_screen.dart';
import 'sqlite/notes_list_screen.dart';
import 'file_storage/file_storage_screen.dart';
import 'hybrid_app/hybrid_home_screen.dart';
import 'hybrid_app/settings_screen.dart';
import 'sqlite/note_detail_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persistence Demo',
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      initialRoute: '/',
      routes: {
        '/': (_) => HybridHomeScreen(),
        '/username': (_) => UsernameScreen(),
        '/counter': (_) => CounterScreen(),
        '/theme': (_) => ThemeToggleScreen(),
        '/notes': (_) => NotesListScreen(),
        '/file': (_) => FileStorageScreen(),
        '/settings': (_) => SettingsScreen(),
      },
    );
  }
}
