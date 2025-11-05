import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/models/text_element_model.dart';
import 'dart:math';

class ControlHandles extends StatefulWidget {
  const ControlHandles({
    super.key,
    required this.model,
    required this.onScale,
    required this.onRotate,
  });

  final TextElementModel model;
  final ValueChanged<double> onScale;
  final ValueChanged<double> onRotate;

  @override
  State<ControlHandles> createState() => _ControlHandlesState();
}

class _ControlHandlesState extends State<ControlHandles> {
  double _initialRotation = 0.0;
  double _initialAngle = 0.0;

  @override
  Widget build(BuildContext context) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: widget.model.text,
        style: widget.model.style.copyWith(fontSize: widget.model.size, color: widget.model.color),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    final size = textPainter.size;
    final center = size.center(Offset.zero);

    return Positioned(
      left: widget.model.position.dx,
      top: widget.model.position.dy,
      child: Transform.rotate(
        angle: widget.model.rotation,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Bounding box
            Positioned(
              left: -4,
              top: -4,
              child: Container(
                width: size.width + 8,
                height: size.height + 8,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 1),
                ),
              ),
            ),
            // Scale handles
            _buildScaleHandle(alignment: Alignment.topLeft, size: size, onPanUpdate: (details) => _onScale(details, size, center)),
            _buildScaleHandle(alignment: Alignment.topRight, size: size, onPanUpdate: (details) => _onScale(details, size, center)),
            _buildScaleHandle(alignment: Alignment.bottomLeft, size: size, onPanUpdate: (details) => _onScale(details, size, center)),
            _buildScaleHandle(alignment: Alignment.bottomRight, size: size, onPanUpdate: (details) => _onScale(details, size, center)),
            // Rotate handle
            Positioned(
              left: size.width / 2 - 8,
              top: -24,
              child: GestureDetector(
                onPanStart: (details) {
                  final touchPoint = (context.findRenderObject() as RenderBox).globalToLocal(details.globalPosition);
                  _initialAngle = (touchPoint - center).direction;
                  _initialRotation = widget.model.rotation;
                },
                onPanUpdate: (details) {
                  final touchPoint = (context.findRenderObject() as RenderBox).globalToLocal(details.globalPosition);
                  final currentAngle = (touchPoint - center).direction;
                  final angleDiff = currentAngle - _initialAngle;
                  widget.onRotate(_initialRotation + angleDiff);
                },
                child: _buildHandle(icon: Icons.rotate_right),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScaleHandle({
    required Alignment alignment,
    required Size size,
    required Function(DragUpdateDetails) onPanUpdate,
  }) {
    return Positioned(
      left: alignment.x * size.width / 2 + size.width / 2 - 8,
      top: alignment.y * size.height / 2 + size.height / 2 - 8,
      child: GestureDetector(
        onPanUpdate: onPanUpdate,
        child: _buildHandle(),
      ),
    );
  }

  void _onScale(DragUpdateDetails details, Size size, Offset center) {
    final renderBox = context.findRenderObject() as RenderBox;
    final previousOffset = renderBox.globalToLocal(details.globalPosition - details.delta);
    final currentOffset = renderBox.globalToLocal(details.globalPosition);

    final previousDistance = (previousOffset - center).distance;
    final currentDistance = (currentOffset - center).distance;

    widget.onScale(currentDistance / previousDistance);
  }

  Widget _buildHandle({IconData? icon}) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: icon != null ? Icon(icon, color: Colors.white, size: 12) : null,
    );
  }
}
