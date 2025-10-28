import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'note_model.dart';
import 'note_detail_screen.dart';

class NotesListScreen extends StatefulWidget {
  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  List<Note> notes = [];

  void _refresh() async {
    final data = await NotesDatabase.instance.readAll();
    setState(() => notes = data.map((e) => Note.fromMap(e)).toList());
  }

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _addNote() async {
    await NotesDatabase.instance.insert({'title': 'New Note', 'content': 'Hello'});
    _refresh();
  }

  void _delete(int id) async {
    await NotesDatabase.instance.delete(id);
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes List')),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, i) {
          final note = notes[i];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(note.content),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note)),
            ).then((_) => _refresh()),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _delete(note.id!),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
