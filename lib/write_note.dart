import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import './models/note_model.dart';
import './providers/diary_provider.dart';

class WriteNoteScreen extends StatefulWidget {
  final DateTime? selectedDate;
  final Note? existingNote;

  const WriteNoteScreen({super.key, this.selectedDate, this.existingNote});

  @override
  State<WriteNoteScreen> createState() => _WriteNoteScreenState();
}

class _WriteNoteScreenState extends State<WriteNoteScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  late String formattedDate;
  
  // LOGIK MOOD TRACKER
  String _selectedMood = "😊"; 
  final List<String> _moods = ["😊", "🥰", "😂", "🤔", "😢", "😡", "😴"];

  @override
  void initState() {
    super.initState();
    if (widget.existingNote != null) {
      formattedDate = widget.existingNote!.date;
      _titleController.text = widget.existingNote!.title;
      _contentController.text = widget.existingNote!.content;
      _selectedMood = widget.existingNote!.mood; // Ambil mood lama jika edit
    } else {
      DateTime dateToDisplay = widget.selectedDate ?? DateTime.now();
      formattedDate = DateFormat('EEE, d MMM yyyy').format(dateToDisplay);
    }
  }

  void _saveNote() {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Content cannot be empty!")),
      );
      return;
    }

    final diaryProvider = Provider.of<DiaryProvider>(context, listen: false);

    if (widget.existingNote != null) {
      final updatedNote = widget.existingNote!.copyWith(
        title: _titleController.text.isEmpty ? "No Title" : _titleController.text,
        content: _contentController.text,
        mood: _selectedMood,
      );
      diaryProvider.updateNote(updatedNote);
    } else {
      final newNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.isEmpty ? "No Title" : _titleController.text,
        content: _contentController.text,
        date: formattedDate,
        mood: _selectedMood,
      );
      diaryProvider.addNote(newNote);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _saveNote,
            icon: const Icon(Icons.check, color: Colors.cyan, size: 30),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // SELECTION MOOD
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _moods.map((emoji) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedMood = emoji),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _selectedMood == emoji ? Colors.cyan.withOpacity(0.2) : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(emoji, style: const TextStyle(fontSize: 28)),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ListView(
                children: [
                  Text(formattedDate.toUpperCase(), style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  TextField(
                    controller: _titleController,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    decoration: const InputDecoration(hintText: "Title", border: InputBorder.none),
                  ),
                  TextField(
                    controller: _contentController,
                    maxLines: null,
                    style: const TextStyle(fontSize: 18),
                    decoration: const InputDecoration(hintText: "Tell your story...", border: InputBorder.none),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}