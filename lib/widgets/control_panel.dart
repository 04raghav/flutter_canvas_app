import 'package:flutter/material.dart';
import 'package:flutter_canvas_app/models/text_element_model.dart';
import 'package:provider/provider.dart';
import '../state/editor_state.dart';

class ControlPanel extends StatefulWidget {
  const ControlPanel({super.key});

  @override
  State<ControlPanel> createState() => _ControlPanelState();
}

class _ControlPanelState extends State<ControlPanel> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _textController.addListener(_handleContentChange);
  }

  @override
  void dispose() {
    _textController.removeListener(_handleContentChange);
    _textController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateControllerText();
  }

  @override
  void didUpdateWidget(covariant ControlPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateControllerText();
  }

  void _updateControllerText() {
    final state = Provider.of<EditorState>(context, listen: false);
    final selected = state.selectedElement;
    final isSelected = selected != null && selected.id != -1;

    if (isSelected && _textController.text != selected!.content) {
      _textController.text = selected.content;
      _textController.selection = TextSelection.fromPosition(TextPosition(offset: _textController.text.length));
    } else if (!isSelected) {
      _textController.text = 'Select text to edit';
    }
  }

  void _handleContentChange() {
    final state = Provider.of<EditorState>(context, listen: false);
    final selected = state.selectedElement;
    
    if (selected != null && selected.id != -1 && selected.content != _textController.text) {
      state.updateElementProperty('content', _textController.text);
    }
  }

  Widget _buildAlignmentButton(EditorState state, TextElement selected, TextAlign alignment, IconData icon) {
    return IconButton(
      icon: Icon(icon, size: 20, color: selected.textAlign == alignment ? Colors.blue : Colors.black54),
      onPressed: () {
        state.updateElementProperty('textAlign', alignment);
        state.saveCurrentState();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<EditorState>(context);
    final selected = state.selectedElement;
    final isSelected = selected != null && selected.id != -1;
    
    if (isSelected) {
       if (_textController.text != selected!.content) {
          _textController.text = selected.content;
          _textController.selection = TextSelection.fromPosition(TextPosition(offset: _textController.text.length));
       }
    }


    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isSelected)
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _textController,
                  decoration: InputDecoration(
                    labelText: 'Edit Text Content',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                  onSubmitted: (_) => state.saveCurrentState(),
                ),
                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('Size:'),
                          IconButton(
                            icon: const Icon(Icons.remove, size: 16),
                            onPressed: () {
                              state.updateElementProperty('fontSize', (selected!.fontSize - 2).clamp(10.0, 72.0));
                              state.saveCurrentState();
                            },
                          ),
                          Text(selected!.fontSize.round().toString()),
                          IconButton(
                            icon: const Icon(Icons.add, size: 16),
                            onPressed: () {
                              state.updateElementProperty('fontSize', (selected.fontSize + 2).clamp(10.0, 72.0));
                              state.saveCurrentState();
                            },
                          ),
                          const SizedBox(width: 8),
                        ],
                      ),

                      IconButton(
                        icon: Icon(Icons.color_lens, color: selected.color),
                        onPressed: () {
                          final nextColor = selected.color == Colors.black ? Colors.red : selected.color == Colors.red ? Colors.blue : Colors.black;
                          state.updateElementProperty('color', nextColor);
                          state.saveCurrentState();
                        },
                      ),
                      const SizedBox(width: 8),

                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.format_bold, color: selected.fontWeight == FontWeight.bold ? Colors.blue : Colors.black54),
                            onPressed: () {
                              state.updateElementProperty('fontWeight', selected.fontWeight == FontWeight.bold ? FontWeight.normal : FontWeight.bold);
                              state.saveCurrentState();
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.format_italic, color: selected.fontStyle == FontStyle.italic ? Colors.blue : Colors.black54),
                            onPressed: () {
                              state.updateElementProperty('fontStyle', selected.fontStyle == FontStyle.italic ? FontStyle.normal : FontStyle.italic);
                              state.saveCurrentState();
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.format_underlined, color: selected.decoration == TextDecoration.underline ? Colors.blue : Colors.black54),
                            onPressed: () {
                              state.updateElementProperty('decoration', selected.decoration == TextDecoration.underline ? TextDecoration.none : TextDecoration.underline);
                              state.saveCurrentState();
                            },
                          ),
                          const SizedBox(width: 8),
                        ],
                      ),

                      Row(
                        children: [
                          _buildAlignmentButton(state, selected, TextAlign.left, Icons.format_align_left),
                          _buildAlignmentButton(state, selected, TextAlign.center, Icons.format_align_center),
                          _buildAlignmentButton(state, selected, TextAlign.right, Icons.format_align_right),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          color: Colors.white,
          child: ElevatedButton.icon(
            onPressed: state.addElement,
            icon: const Icon(Icons.text_fields),
            label: const Text('Add Text'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          ),
        ),
      ],
    );
  }
}