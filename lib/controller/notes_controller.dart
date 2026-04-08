import 'package:get/state_manager.dart';
import 'package:sticky/model/notes_model.dart';
import 'package:flutter/material.dart';
import 'package:sticky/storage/storage_helper.dart';

class NotesController extends GetxController {
  RxList<NotesModel> notes = <NotesModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotesFromStorage();
  }

  Future<void> _loadNotesFromStorage() async {
    final loadedNotes = await StorageHelper.loadNotes();
    notes.assignAll(loadedNotes);
  }

  final List<Color> availableColors = [
    Colors.white,
    const Color(0xFFFF3F80), // Pink
    const Color(0xFF75F831), // Green
    const Color(0xFF2CB0FE), // Blue
    const Color(0xFFF59523), // Orange
    const Color(0xFFFFD500), // Yellow
    const Color(0xFFE2F017), // Lime/Yellow-Green
    Colors.pink,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.yellow,
    Colors.amber,
    Colors.blueAccent,
    Colors.cyan,
    Colors.indigo,
    Colors.purple,
    Colors.pinkAccent,
    Colors.teal,
    Colors.brown,
    Colors.grey,
    Colors.black,
  ];

  createNote({
    required String title,
    required String content,
    required Color color,
  }) async {
    final note = NotesModel(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      color: color,
    );
    notes.add(note);
    await StorageHelper.saveNotes(notes);
  }

  updateNote(int id, String title, String content) async {
    int index = notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      notes[index] = NotesModel(
        id: notes[index].id,
        title: title,
        content: content,
        createdAt: notes[index].createdAt,
        updatedAt: DateTime.now(),
        color: notes[index].color,
      );
      await StorageHelper.saveNotes(notes);
    }
  }

  deleteNote(int id) async {
    notes.removeWhere((note) => note.id == id);
    await StorageHelper.saveNotes(notes);
  }

  // Search Query
  RxString searchQuery = ''.obs;

  // Update search query
  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  List<NotesModel> get filteredNotes {
    if (searchQuery.value.isEmpty) {
      // Return all notes if query is empty
      return notes.toList();
    } else {
      // Filter notes by title and content (case-insensitive)
      return notes.where((note) {
        final query = searchQuery.value.toLowerCase();
        return note.title.toLowerCase().contains(query) ||
               note.content.toLowerCase().contains(query);
      }).toList();
    }
  }
}
