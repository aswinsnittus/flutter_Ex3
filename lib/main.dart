import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() => runApp(const MyApp());

class Note {
  final String title;
  final DateTime time;
  Note({required this.title, required this.time});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ASWIN SNITTU S Notes Taking App',
      home: NotesHomePage(),
    );
  }
}

class NotesHomePage extends StatefulWidget {
  const NotesHomePage({super.key});

  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage> {
  final TextEditingController _controller = TextEditingController();
  final List<Note> _notes = [
    Note(title: 'Welcome note: Start typing below.', time: DateTime.now()),
    Note(title: 'Tip: Long press to delete notes.', time: DateTime.now()),
  ];

  void _addNote() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Enter a note to add')));
      return;
    }
    setState(() {
      _notes.insert(0, Note(title: text, time: DateTime.now()));
      _controller.clear();
    });
  }

  void _deleteNoteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Note'),
        content: Text('Delete "${_notes[index].title}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () {
                setState(() => _notes.removeAt(index));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Note deleted')));
              },
              child: const Text('Delete'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final format = DateFormat('dd MMM yyyy, hh:mm a');
    return Scaffold(
      appBar: AppBar(
        title: const Text('ASWIN SNITTU S Notes Taking App'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                        hintText: 'Enter a new note...',
                        border: OutlineInputBorder()),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: _addNote, child: const Text('Add')),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(),
            Expanded(
              // 🔹 Dynamic ListView from EX 3 logic
              child: ListView.builder(
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          child: Text(note.title[0].toUpperCase()),
                        ),
                        title: Text(note.title),
                        subtitle: Text(format.format(note.time)),
                        trailing: TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white),
                          child: const Text('Delete'),
                          onPressed: () => _deleteNoteDialog(index),
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text('"${note.title}" selected'),
                              duration: const Duration(seconds: 2)));
                        },
                      ),
                      const Divider(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
