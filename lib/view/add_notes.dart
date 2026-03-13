import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sticky/controller/notes_controller.dart';

class AddNotes extends StatefulWidget {
  const AddNotes({super.key});

  @override
  State<AddNotes> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotes> {
  // White color is selected by default
  Color _selectedColor = Colors.white;
  final controller = Get.put(NotesController());
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  Widget _buildColorBox(Color color, [bool hasBorder = false]) {
    final isSelected = _selectedColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColor = color;
        });
      },
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color,
          border: isSelected
              ? Border.all(color: Colors.black45, width: 2)
              : (hasBorder
                    ? Border.all(color: Colors.grey.shade300, width: 2)
                    : null),
          borderRadius: BorderRadius.circular(4),
        ),
        // Draw an 'X' icon or something if we want to show it's selected, otherwise just the border is fine.
        child: isSelected ? const Icon(Icons.check, color: Colors.black45, size: 20) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F5), // Light cream background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'ADD NOTE',
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 8.0, bottom: 8.0),
            child: ElevatedButton(
              onPressed: () {
                controller.createNote(
                  title: titleController.text,
                  content: contentController.text,
                  color: _selectedColor,
                );
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                elevation: 0,
              ),
              child: const Text(
                'Save',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: titleController,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Note Title',
                      hintStyle: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black26,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: TextField(
                      controller: contentController,
                      maxLines: null,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Start writing...',
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: Colors.black26,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom Tools
          Container(
            padding: const EdgeInsets.only(
              top: 20.0,
              bottom: 30.0,
              left: 16.0,
              right: 16.0,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFFF2EFEB), // Slightly darker bottom area
            ),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildColorBox(Colors.white, true), // Default white card
                    _buildColorBox(const Color(0xFFFF3F80)), // Pink
                    _buildColorBox(const Color(0xFF75F831)), // Green
                    _buildColorBox(const Color(0xFF2CB0FE)), // Blue
                    _buildColorBox(const Color(0xFFF59523)), // Orange
                    _buildColorBox(const Color(0xFFFFD500)), // Yellow
                    _buildColorBox(
                      const Color(0xFFE2F017),
                    ), // Lime/Yellow-Green
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
