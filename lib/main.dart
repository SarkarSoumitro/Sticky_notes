import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sticky/view/home_screen.dart';
import 'package:sticky/controller/notes_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(NotesController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
