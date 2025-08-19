import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';

class SecureTextFormField extends StatefulWidget {
  final String title;
  final String hintText;
  final FormFieldValidator? validator;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  const SecureTextFormField({
    super.key,
    required this.controller,
    required this.title,
    required this.hintText,
    this.validator,
    this.focusNode,
    this.nextFocusNode,
  });

  @override
  State<SecureTextFormField> createState() => _SecureTextFormFieldState();
}

class _SecureTextFormFieldState extends State<SecureTextFormField> {
  bool _isObscurePassword = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormFieldCustom(
      title: widget.title,
      hintText: widget.hintText,
      controller: widget.controller,
      focusNode: widget.focusNode,
      nextFocusNode: widget.nextFocusNode,
      obscureText: !_isObscurePassword,
      validator: widget.validator,
      suffixIcon: IconButton(
        icon: Icon(
          _isObscurePassword ? Icons.visibility_off : Icons.visibility,
          color: theme.colorScheme.onTertiary,
        ),
        onPressed: () {
          setState(() {
            _isObscurePassword = !_isObscurePassword;
          });
        },
      ),
    );
  }
}
