import 'package:flutter/material.dart';

bool isKeyboardVisible({required BuildContext context}) {
  return (MediaQuery.of(context).viewInsets.bottom != 0);
}
