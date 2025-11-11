import 'package:flutter/material.dart';
import 'package:flutter_canvas_app/models/text_element_model.dart';

class EditorState extends ChangeNotifier {
  List<List<TextElement>> _history = [];
  int _currentIndex = -1;

  List<TextElement> _elements = [];
  int? _selectedId;

  List<TextElement> get elements => _elements;
  int? get selectedId => _selectedId;
  TextElement? get selectedElement => _elements.firstWhere(
        (el) => el.id == _selectedId,
        orElse: () => TextElement(id: -1),
      );

  bool get canUndo => _currentIndex > 0;
  bool get canRedo => _currentIndex < _history.length - 1;

  EditorState() {
    _elements = [
      TextElement(id: 1, content: "Your text", x: 100, y: 200, fontSize: 32.0),
    ];
    _selectedId = 1;
    _commitState();
  }

  void _commitState() {
    final newHistoryState = _elements.map((e) => e.clone()).toList();

    if (_currentIndex < _history.length - 1) {
      _history = _history.sublist(0, _currentIndex + 1);
    }

    _history.add(newHistoryState);
    _currentIndex = _history.length - 1;
    notifyListeners();
  }

  void _loadState(List<TextElement> state) {
    _elements = state.map((e) => e.clone()).toList();
    if (_selectedId != null && !_elements.any((e) => e.id == _selectedId)) {
      _selectedId = null;
    }
    notifyListeners();
  }

  void undo() {
    if (canUndo) {
      _currentIndex--;
      _loadState(_history[_currentIndex]);
    }
  }

  void redo() {
    if (canRedo) {
      _currentIndex++;
      _loadState(_history[_currentIndex]);
    }
  }

  void addElement() {
    final newElement = TextElement(
      id: DateTime.now().millisecondsSinceEpoch,
      content: "New Text",
      x: 150,
      y: 150,
    );
    _elements.add(newElement);
    _selectedId = newElement.id;
    _commitState();
  }

  void selectElement(int? id) {
    if (_selectedId != id) {
      _selectedId = id;
      notifyListeners();
    }
  }

  void updateElementPosition(int id, double dx, double dy) {
    final element = _elements.firstWhere((e) => e.id == id);
    element.x += dx;
    element.y += dy;
    notifyListeners();
  }

  void updateElementProperty(String property, dynamic value) {
    final element = selectedElement;
    if (element == null || element.id == -1) return;

    switch (property) {
      case 'content':
        element.content = value as String;
        break;
      case 'fontSize':
        element.fontSize = value as double;
        break;
      case 'fontWeight':
        element.fontWeight = value as FontWeight;
        break;
      case 'fontStyle':
        element.fontStyle = value as FontStyle;
        break;
      case 'decoration':
        element.decoration = value as TextDecoration;
        break;
      case 'textAlign':
        element.textAlign = value as TextAlign;
        break;
      case 'color':
        element.color = value as Color;
        break;
    }
    notifyListeners();
  }

  void saveCurrentState() {
    _commitState();
  }
}