import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/editor_state.dart';
import '../widgets/movable_text_widget.dart';
import '../widgets/control_panel.dart';

class TextEditorScreen extends StatelessWidget {
  const TextEditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final canvasSize = screenWidth - 32;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Text Editor'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        actions: [
          Consumer<EditorState>(
            builder: (context, state, child) {
              return IconButton(
                icon: const Icon(Icons.undo),
                onPressed: state.canUndo ? state.undo : null,
              );
            },
          ),
          Consumer<EditorState>(
            builder: (context, state, child) {
              return IconButton(
                icon: const Icon(Icons.redo),
                onPressed: state.canRedo ? state.redo : null,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<EditorState>(
        builder: (context, state, child) {
          return Center(
            child: Container(
              width: canvasSize,
              height: canvasSize,
              margin: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () => state.selectElement(null),
                child: Stack(
                  children: state.elements.map((element) {
                    return MovableTextWidget(
                      element: element,
                      isSelected: element.id == state.selectedId,
                      onSelect: state.selectElement,
                    );
                  }).toList(),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const ControlPanel(),
    );
  }
}