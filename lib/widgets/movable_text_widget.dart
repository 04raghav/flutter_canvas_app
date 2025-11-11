import 'package:flutter/material.dart';
import 'package:flutter_canvas_app/models/text_element_model.dart';
import 'package:provider/provider.dart';
import '../state/editor_state.dart';

class MovableTextWidget extends StatelessWidget {
  final TextElement element;
  final bool isSelected;
  final Function(int) onSelect;

  const MovableTextWidget({
    required this.element,
    required this.isSelected,
    required this.onSelect,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<EditorState>(context, listen: false);

    return Positioned(
      left: element.x,
      top: element.y,
      child: GestureDetector(
        onTap: () => onSelect(element.id),
        onPanUpdate: (details) {
          state.updateElementPosition(
            element.id,
            details.delta.dx,
            details.delta.dy,
          );
        },
        onPanEnd: (_) {
          state.saveCurrentState();
        },
        child: Container(
          decoration: BoxDecoration(
            border: isSelected
                ? Border.all(color: Colors.blue.shade600, width: 2, style: BorderStyle.solid)
                : Border.all(color: Colors.transparent, width: 2),
            boxShadow: isSelected
                ? [BoxShadow(color: Colors.blue.withOpacity(0.2), blurRadius: 4)]
                : null,
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Text(
            element.content,
            textAlign: element.textAlign,
            style: TextStyle(
              fontSize: element.fontSize,
              fontWeight: element.fontWeight,
              fontStyle: element.fontStyle,
              decoration: element.decoration,
              color: element.color,
            ),
          ),
        ),
      ),
    );
  }
}