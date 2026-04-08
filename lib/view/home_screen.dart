import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:sticky/controller/notes_controller.dart';
import 'package:sticky/view/add_notes.dart';
import 'package:sticky/view/edit_notes.dart';
import 'package:sticky/view/widgets/card.dart';
import 'package:sticky/view/widgets/home_sliver_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Color> noteColors = [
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
  ];

  final rotations = [-2.5, 2.2, -1.5, 2.5, -2.0, 1.8];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotesController());
    final random = Random();

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          const HomeSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const Divider(color: Colors.grey, thickness: .4, height: 1),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Obx(
                    () => Wrap(
                      alignment: WrapAlignment.start,
                      runAlignment: WrapAlignment.start,
                      spacing: 20,
                      runSpacing: 25,
                      children: List.generate(controller.filteredNotes.length, (
                        index,
                      ) {
                        final note = controller.filteredNotes[index];
                        return GestureDetector(
                          onTap: () => Get.to(() => EditNotes(note: note)),
                          child: StickyNoteCard(
                            color: note.color,
                            rotation:
                                rotations[random.nextInt(rotations.length)],
                            title: note.title,
                            content: note.content,
                            updatedAt: note.updatedAt,
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        elevation: 5,
        onPressed: () {
          Get.to(() => const AddNotes());
        },
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
