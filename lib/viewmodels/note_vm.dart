import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/db_service.dart';

class NotesViewModel extends ChangeNotifier {
  List<Note> notes = [];
  final DBService _db = DBService();

  NotesViewModel(){
    loadNotes();
  }
  
  Future<void> loadNotes() async {
    notes = await _db.getNotes();
    notifyListeners();
  }

  Future<void> addNote(String text) async {
    if (text.isEmpty) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.addNote(Note(text: text, createdDateTime: now));
    await loadNotes();
  }

  Future<void> editNote(Note note) async {
    await _db.editNote(note);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _db.deleteNote(id);
    await loadNotes();
  }
}