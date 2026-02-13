import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note_model.dart';

class DiaryProvider with ChangeNotifier {
  List<Note> _notes = [];

  // Getter untuk membolehkan skrin lain baca senarai nota
  List<Note> get notes => _notes;

  // 1. MUATKAN NOTA (Load from SharedPreferences)
  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? notesString = prefs.getString('user_notes');

    if (notesString != null) {
      final List<dynamic> decodedData = json.decode(notesString);
      // Tukar setiap data JSON kepada objek Note
      _notes = decodedData.map((item) => Note.fromMap(item)).toList();
    }
    notifyListeners(); // Update UI
  }

  // 2. SIMPAN NOTA (Save to SharedPreferences)
  Future<void> saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    // Tukar senarai objek Note kepada format JSON String
    final String encodedData = json.encode(
      _notes.map((note) => note.toMap()).toList(),
    );
    await prefs.setString('user_notes', encodedData);
  }

  // 3. TAMBAH NOTA BARU
  void addNote(Note note) {
    _notes.add(note);
    saveNotes(); // Simpan ke memori
    notifyListeners(); // Update UI secara real-time
  }

  // 4. KEMASKINI NOTA (Update/Edit)
  void updateNote(Note updatedNote) {
    final index = _notes.indexWhere((note) => note.id == updatedNote.id);
    if (index != -1) {
      _notes[index] = updatedNote;
      saveNotes();
      notifyListeners();
    }
  }

  // 5. PADAM NOTA
  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    saveNotes();
    notifyListeners();
  }
}