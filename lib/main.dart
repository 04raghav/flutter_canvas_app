import 'package:flutter/material.dart';
import 'package:flutter_canvas_app/text_editor_screen.dart';
import 'package:provider/provider.dart';
import 'state/editor_state.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => EditorState(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Text Editor Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const TextEditorScreen(),
    );
  }
}