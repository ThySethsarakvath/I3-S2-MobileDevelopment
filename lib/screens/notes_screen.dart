import 'package:flutter/material.dart';
import '../db/note_database.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final NoteDatabase _dbHelper = NoteDatabase();
  late Future<List<Map<String, dynamic>>> _notesFuture;

  @override
  void initState() {
    super.initState();
    _refreshNotes();
  }

  void _refreshNotes() {
    setState(() {
      _notesFuture = _dbHelper.getAllNotes();
    });
  }

  void _showNoteForm([Map<String, dynamic>? existingNote]) {
    final titleController = TextEditingController(text: existingNote?['title'] ?? '');
    final bodyController = TextEditingController(text: existingNote?['body'] ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 16, left: 16, right: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
              autofocus: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Body'),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.trim().isEmpty) return;

                final note = {
                  'title': titleController.text.trim(),
                  'body': bodyController.text.trim(),
                  'createdAt': DateTime.now().toIso8601String(),
                };

                if (existingNote == null) {
                  await _dbHelper.insertNote(note); // Create
                } else {
                  note['id'] = existingNote['id'].toString(); // Keep existing ID
                  await _dbHelper.updateNote(note); // Update
                }

                if (mounted) Navigator.pop(context);
                _refreshNotes();
              },
              child: Text(existingNote == null ? 'Save Note' : 'Update Note'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showOptionsDialog(Map<String, dynamic> note) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Note Options'),
        content: const Text('What would you like to do with this note?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showNoteForm(note); // Open form with existing data
            },
            child: const Text('Edit'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              await _dbHelper.deleteNote(note['id']);
              if (mounted) Navigator.pop(context);
              _refreshNotes(); // Refresh list
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SQLite Notes')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _notesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          final notes = snapshot.data ?? [];
          
          if (notes.isEmpty) {
            return const Center(child: Text('No notes yet. Tap + to add one!'));
          }

          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(note['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    note['body'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onLongPress: () => _showOptionsDialog(note), // Trigger options
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}