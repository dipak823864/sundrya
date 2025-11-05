import 'package:flutter/material.dart';
import 'package:sundrya_editor/sundrya_editor/models/text_element_model.dart';

class TextElement extends StatefulWidget {
  const TextElement({
    super.key,
    required this.model,
    this.onTap,
    this.onUpdate,
    this.onDragUpdate,
  });

  final TextElementModel model;
  final VoidCallback? onTap;
  final ValueChanged<String>? onUpdate;
  final ValueChanged<Offset>? onDragUpdate;

  @override
  State<TextElement> createState() => _TextElementState();
}

class _TextElementState extends State<TextElement> {
  bool _isEditing = false;
  late TextEditingController _textEditingController;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController(text: widget.model.text);
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && _isEditing) {
      widget.onUpdate?.call(_textEditingController.text);
      setState(() => _isEditing = false);
    }
  }

  @override
  void didUpdateWidget(covariant TextElement oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.model.text != oldWidget.model.text) {
      _textEditingController.text = widget.model.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.model.position.dx,
      top: widget.model.position.dy,
      child: Transform.rotate(
        angle: widget.model.rotation,
        child: GestureDetector(
          onTap: widget.onTap,
          onDoubleTap: () {
            setState(() => _isEditing = true);
            _focusNode.requestFocus();
          },
          onPanUpdate: (details) => widget.onDragUpdate?.call(details.delta),
          child: _isEditing ? _buildTextField() : _buildText(),
        ),
      ),
    );
  }

  Widget _buildText() {
    return Text(
      widget.model.text,
      style: widget.model.style.copyWith(
        fontSize: widget.model.size,
        color: widget.model.color,
      ),
    );
  }

  Widget _buildTextField() {
    final textPainter = TextPainter(
      text: TextSpan(
        text: _textEditingController.text,
        style: widget.model.style.copyWith(fontSize: widget.model.size),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    final width = textPainter.width + 20;

    return SizedBox(
      width: width,
      child: TextField(
        controller: _textEditingController,
        focusNode: _focusNode,
        autofocus: true,
        onSubmitted: (text) {
          widget.onUpdate?.call(text);
          setState(() => _isEditing = false);
        },
        style: widget.model.style.copyWith(
          fontSize: widget.model.size,
          color: widget.model.color,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
