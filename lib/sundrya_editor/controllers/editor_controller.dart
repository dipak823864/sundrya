import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/models/element_model.dart';

class EditorController extends ChangeNotifier {
  final List<ElementModel> _elements = [];
  String? _selectedElementId;

  List<ElementModel> get elements => _elements;
  String? get selectedElementId => _selectedElementId;

  void addElement(ElementModel element) {
    _elements.add(element);
    notifyListeners();
  }

  void selectElement(String id) {
    _selectedElementId = id;
    notifyListeners();
  }

  void deselectElement() {
    _selectedElementId = null;
    notifyListeners();
  }

  void updateElement(ElementModel element) {
    final index = _elements.indexWhere((e) => e.id == element.id);
    if (index != -1) {
      _elements[index] = element;
      notifyListeners();
    }
  }
}
