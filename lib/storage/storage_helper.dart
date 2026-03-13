import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sticky/model/notes_model.dart';

class StorageHelper {
  static const String _key = 'notes';

  static Future<void> saveNotes(List<NotesModel> notes) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(
      notes.map((note) => note.toJson()).toList(),
    );
    await prefs.setString(_key, encodedData);
    print("Notes saved to storage: $encodedData");
  }

  static Future<List<NotesModel>> loadNotes() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_key);
    print("Notes loaded from storage: $encodedData");

    if (encodedData != null) {
      try {
        final List<dynamic> decodedData = jsonDecode(encodedData);
        return decodedData
            .map((item) => NotesModel.fromJson(item))
            .toList();
      } catch (e) {
        print("Error decoding notes: $e");
        return [];
      }
    } else {
      return [];
    }
  }
}
