import 'package:flutter/material.dart';

enum AltayoInputVariant { text, password, search, multiline, otp }

class AltayoTextInput extends StatefulWidget {
  const AltayoTextInput({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.variant = AltayoInputVariant.text,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final AltayoInputVariant variant;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  State<AltayoTextInput> createState() => _AltayoTextInputState();
}

class _AltayoTextInputState extends State<AltayoTextInput> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.variant == AltayoInputVariant.password;
    final isSearch = widget.variant == AltayoInputVariant.search;

    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      validator: widget.validator,
      onChanged: widget.onChanged,
      obscureText: isPassword && _obscured,
      maxLines: widget.variant == AltayoInputVariant.multiline ? 4 : 1,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon:
            widget.prefixIcon ?? (isSearch ? const Icon(Icons.search) : null),
        suffixIcon: isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscured = !_obscured),
                icon: Icon(_obscured ? Icons.visibility : Icons.visibility_off),
              )
            : widget.suffixIcon,
      ),
    );
  }
}
