import 'package:flutter/material.dart';

class TextFormFieldCustom extends StatelessWidget {
  final String title;
  final String? hintText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool? obscureText;
  final int? maxLines;
  final TextInputType keyboardType;
  final FormFieldValidator? validator;
  final bool readOnly;
  final Function(String)? onChanged;
  final Widget? suffixIcon;
  final bool isBorderEnabled;
  final TextDirection? textDirection;
  const TextFormFieldCustom({
    super.key,
    this.title = '',
    this.hintText,
    required this.controller,
    this.focusNode,
    this.nextFocusNode,
    this.obscureText,
    this.keyboardType = TextInputType.name,
    this.validator,
    this.readOnly = false,
    this.onChanged,
    this.suffixIcon,
    this.isBorderEnabled = true,
    this.textDirection,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title,
              style: theme.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        TextFormField(
          maxLines: maxLines,
          textDirection: textDirection,
          focusNode: focusNode,
          textInputAction: nextFocusNode != null
              ? TextInputAction.next
              : TextInputAction.done,
          onEditingComplete: () => _changeFocus(context),
          cursorColor: theme.colorScheme.primary,
          controller: controller,
          obscureText: obscureText ?? false,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onChanged: onChanged,
          validator: (value) {
            if (validator != null) {
              return validator!(value);
            }
            return null;
          },
          decoration: InputDecoration(
            suffixIcon: suffixIcon,
            hintText: hintText,
            hintStyle: theme.textTheme.labelLarge
                ?.copyWith(color: theme.colorScheme.surface),
            errorMaxLines: 4,
            border: !isBorderEnabled
                ? InputBorder.none
                : OutlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.surface),
                    borderRadius: BorderRadius.circular(8),
                  ),
            enabledBorder: !isBorderEnabled
                ? InputBorder.none
                : OutlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.surface),
                    borderRadius: BorderRadius.circular(8),
                  ),
            focusedBorder: !isBorderEnabled
                ? InputBorder.none
                : OutlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.primary),
                    borderRadius: BorderRadius.circular(8),
                  ),
            contentPadding: const EdgeInsetsDirectional.symmetric(
                vertical: 10, horizontal: 20),
          ),
        )
      ],
    );
  }

  void _changeFocus(BuildContext context) {
    focusNode?.unfocus();
    if (nextFocusNode != null) {
      FocusScope.of(context).requestFocus(nextFocusNode);
    }
  }
}
