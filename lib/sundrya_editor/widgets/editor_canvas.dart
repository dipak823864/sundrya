import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/controllers/editor_controller.dart';
import 'package:sundrya_editor/sundrya_editor/models/text_element_model.dart';
import 'package:sundrya_editor/sundrya_editor/widgets/control_handles.dart';
import 'package:sundrya_editor/sundrya_editor/widgets/text_element.dart';

class EditorCanvas extends StatefulWidget {
  const EditorCanvas({super.key, required this.controller});

  final EditorController controller;

  @override
  State<EditorCanvas> createState() => _EditorCanvasState();
}

class _EditorCanvasState extends State<EditorCanvas> {
  final TransformationController _transformationController = TransformationController();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerUpdate);
    super.dispose();
  }

  void _onControllerUpdate() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.controller.deselectElement(),
      child: InteractiveViewer(
        transformationController: _transformationController,
        minScale: 0.1,
        maxScale: 10.0,
        child: Container(
          color: Colors.grey[200],
          child: Stack(
            children: [
              ...widget.controller.elements.map((element) {
                if (element is TextElementModel) {
                  return TextElement(
                    model: element,
                    onTap: () => widget.controller.selectElement(element.id),
                    onUpdate: (text) {
                      element.text = text;
                      widget.controller.updateElement(element);
                    },
                    onDragUpdate: (delta) {
                      element.position += delta;
                      widget.controller.updateElement(element);
                    },
                  );
                }
                return const SizedBox.shrink();
              }),
              if (widget.controller.selectedElementId != null)
                ControlHandles(
                  model: widget.controller.elements.firstWhere(
                    (e) => e.id == widget.controller.selectedElementId,
                  ) as TextElementModel,
                  onScale: (scale) {
                    final element = widget.controller.elements.firstWhere(
                      (e) => e.id == widget.controller.selectedElementId,
                    ) as TextElementModel;
                    element.size *= scale;
                    widget.controller.updateElement(element);
                  },
                  onRotate: (rotation) {
                    final element = widget.controller.elements.firstWhere(
                      (e) => e.id == widget.controller.selectedElementId,
                    ) as TextElementModel;
                    element.rotation = rotation;
                    widget.controller.updateElement(element);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
