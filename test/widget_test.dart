// This is a basic Flutter widget test for the Text Editor application.
// We test key functionalities like adding text and the Undo/Redo history.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// IMPORTANT: We import MainApp, the correct entry widget for the editor.
import 'package:flutter_canvas_app/main.dart';

void main() {
  testWidgets('Text Editor: Undo/Redo and Add Text functionality', (WidgetTester tester) async {
    // 1. Build our Text Editor app.
    await tester.pumpWidget(const MainApp());

    // --- Initial State Verification ---
    
    // Verify the initial default text element ("Abhinav") is present.
    expect(find.text('Abhinav'), findsOneWidget);
    
    // Verify Undo button is initially disabled (canUndo is false).
    Finder undoButton = find.byIcon(Icons.undo);
    // Note: We check if the onPressed callback is null, which indicates disabled.
    expect(tester.widget<IconButton>(undoButton).onPressed, isNull);

    // 2. Action 1: Tap the 'Add Text' button to create a new element.
    await tester.tap(find.text('Add Text'));
    await tester.pumpAndSettle(); // Wait for state change and UI update

    // 3. Verify New State
    // A new element with content 'New Text' should now be visible.
    expect(find.text('New Text'), findsOneWidget);
    
    // Undo should now be enabled.
    expect(tester.widget<IconButton>(undoButton).onPressed, isNotNull);
    
    // 4. Action 2: Tap the 'Undo' icon.
    await tester.tap(undoButton);
    await tester.pumpAndSettle();

    // 5. Verify Undo
    // The 'New Text' element should be gone, restoring the previous state.
    expect(find.text('New Text'), findsNothing);
    
    // Redo should now be enabled.
    Finder redoButton = find.byIcon(Icons.redo);
    expect(tester.widget<IconButton>(redoButton).onPressed, isNotNull);

    // 6. Action 3: Tap the 'Redo' icon.
    await tester.tap(redoButton);
    await tester.pumpAndSettle();

    // 7. Verify Redo
    // The 'New Text' element should reappear.
    expect(find.text('New Text'), findsOneWidget);
    // Redo should now be disabled (back at the end of the history stack).
    expect(tester.widget<IconButton>(redoButton).onPressed, isNull);
  });
}