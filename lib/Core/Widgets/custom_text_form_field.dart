import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Utils/styles_manager.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.label,
    this.helperText = "",
    this.isPassword = false,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.nextFocusNode,
    this.onSubmitted,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  final String label;
  final String helperText;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final void Function(String)? onSubmitted;
  final AutovalidateMode? autovalidateMode;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _obscureText;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  void _togglePassword() {
    HapticFeedback.lightImpact();
    setState(() => _obscureText = !_obscureText);
  }

  void _handleSubmit(String value) {
    if (widget.nextFocusNode != null) {
      FocusScope.of(context).requestFocus(widget.nextFocusNode);
    } else {
      FocusScope.of(context).unfocus();
    }
    widget.onSubmitted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(isFocused ? 0.55 : 0.45),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused
              ? Colors.tealAccent
              : Colors.white70.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: Colors.tealAccent.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : [],
      ),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        focusNode: _focusNode,
        autovalidateMode: widget.autovalidateMode,
        obscureText: _obscureText,
        cursorColor: Colors.white,
        style: StylesManager.bodySmall(
          font: AppFont.LuckiestGuy,
        ).copyWith(color: Colors.white),
        onFieldSubmitted: _handleSubmit,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
          labelText: widget.label,
          labelStyle: StylesManager.bodySmall(font: AppFont.LuckiestGuy)
              .copyWith(
                color: isFocused
                    ? Colors.tealAccent
                    : Colors.white70.withOpacity(.45),
                fontWeight: isFocused ? FontWeight.bold : FontWeight.normal,
              ),
          helperText: widget.helperText.isEmpty ? null : widget.helperText,
          helperStyle: StylesManager.caption(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: Colors.white70.withOpacity(.45), fontSize: 10),
          errorStyle: StylesManager.caption(
            font: AppFont.LuckiestGuy,
          ).copyWith(color: Colors.redAccent, fontSize: 12),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white,
                  ),
                  onPressed: _togglePassword,
                )
              : null,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
