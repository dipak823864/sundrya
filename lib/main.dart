import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/controllers/editor_controller.dart';
import 'package:sundrya_editor/sundrya_editor/models/text_element_model.dart';
import 'package:sundrya_editor/sundrya_editor/widgets/editor_canvas.dart';
import 'package:uuid/uuid.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sundrya Editor Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const EditorPage(),
    );
  }
}

class EditorPage extends StatefulWidget {
  const EditorPage({super.key});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  final EditorController _editorController = EditorController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sundrya Editor'),
      ),
      // The EditorCanvas is the main widget of the sundrya_editor library.
      // It takes an EditorController to manage the state of the canvas.
      body: EditorCanvas(
        controller: _editorController,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTextElement,
        child: const Icon(Icons.add),
      ),
    );
  }

  // This method adds a new text element to the center of the canvas.
  void _addTextElement() {
    final screenSize = MediaQuery.of(context).size;
    final newTextElement = TextElementModel(
      id: const Uuid().v4(),
      text: 'New Text',
      position: Offset(screenSize.width / 2 - 50, screenSize.height / 2 - 50),
      size: 24,
      color: Colors.black,
      rotation: 0,
      style: const TextStyle(),
    );
    _editorController.addElement(newTextElement);
  }
}
