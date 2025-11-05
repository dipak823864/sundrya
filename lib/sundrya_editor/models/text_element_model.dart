import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/models/element_model.dart';

class TextElementModel extends ElementModel {
  TextElementModel({
    required super.id,
    required super.position,
    required super.rotation,
    required this.text,
    required this.style,
    required this.size,
    required this.color,
  });

  String text;
  TextStyle style;
  double size;
  Color color;
}
