import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ControlledTextField extends StatefulWidget {
  final String value;
  final Function(String) onChanged;
  final InputDecoration decoration;
  final TextInputType? keyboardType;
  final String errorText;
  final int? maxLength;
  final int maxLines;
  final bool enabled;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;

  const ControlledTextField({
    required this.value, required this.onChanged, super.key,
    this.decoration = const InputDecoration(),
    this.textCapitalization = TextCapitalization.words,
    this.keyboardType,
    this.maxLength,
    this.errorText = '',
    this.maxLines = 1,
    this.enabled = true,
    this.inputFormatters,
  });

  @override
  State<ControlledTextField> createState() => _ControlledTextFieldState();
}

class _ControlledTextFieldState extends State<ControlledTextField> {
  // The controller is created once and managed by the State object.
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize the controller with the initial value from the widget.
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(ControlledTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && _controller.text != widget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    // Always dispose of the controller to prevent memory leaks.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextFormField(
      controller: _controller,
      onChanged: widget.onChanged,
      decoration: widget.decoration,
      keyboardType: widget.keyboardType,
      maxLength: widget.maxLength,
      maxLines: widget.maxLines,
      enabled: widget.enabled,
      inputFormatters: widget.inputFormatters,
      textCapitalization: widget.textCapitalization,
    );
}

