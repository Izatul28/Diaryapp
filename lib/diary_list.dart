import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/diary_provider.dart';
import './models/note_model.dart';
import './write_note.dart';

class DiaryListScreen extends StatelessWidget {
  const DiaryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final diaryProvider = context.watch<DiaryProvider>();
    final List<Note> allNotes = diaryProvider.notes.reversed.toList();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("Memori 2026", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: allNotes.isEmpty
          ? const Center(child: Text("No diary entries yet. Start adding some!"))
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: allNotes.length,
              itemBuilder: (context, index) {
                final note = allNotes[index];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Colors.grey.withOpacity(0.2)),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => WriteNoteScreen(existingNote: note)),
                      );
                    },
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.cyan[50], shape: BoxShape.circle),
                      child: Text(note.mood, style: const TextStyle(fontSize: 24)),
                    ),
                    title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(note.date, style: const TextStyle(fontSize: 12, color: Colors.cyan)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_sweep_outlined, color: Colors.redAccent),
                      onPressed: () => _confirmDelete(context, diaryProvider, note),
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _confirmDelete(BuildContext context, DiaryProvider provider, Note note) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Note?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              provider.deleteNote(note.id);
              Navigator.pop(context);
            },
            child: const Text("Yes,Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}