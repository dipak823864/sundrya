import 'package:flutter/material.dart';

abstract class ElementModel {
  ElementModel({
    required this.id,
    required this.position,
    required this.rotation,
  });

  final String id;
  Offset position;
  double rotation;
}
