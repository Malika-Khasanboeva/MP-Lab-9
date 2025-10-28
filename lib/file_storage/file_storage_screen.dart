import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class FileStorageScreen extends StatefulWidget {
  @override
  State<FileStorageScreen> createState() => _FileStorageScreenState();
}

class _FileStorageScreenState extends State<FileStorageScreen> {
  String content = '';

  Future<String> get _filePath async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/user_data.txt';
  }

  Future<void> writeData(String text) async {
    final file = File(await _filePath);
    await file.writeAsString(text);
  }

  Future<void> readData() async {
    final file = File(await _filePath);
    if (await file.exists()) {
      final data = await file.readAsString();
      setState(() => content = data);
    } else {
      setState(() => content = 'File not found');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('File Storage Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: controller, decoration: const InputDecoration(labelText: 'Enter text')),
            ElevatedButton(onPressed: () async {
              await writeData(controller.text);
            }, child: const Text('Write to File')),
            ElevatedButton(onPressed: readData, child: const Text('Read from File')),
            const SizedBox(height: 20),
            Text('Content: $content'),
          ],
        ),
      ),
    );
  }
}
