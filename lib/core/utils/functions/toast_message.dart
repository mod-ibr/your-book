import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

showShortToast(
  String message, {
  Color backgroundColor = const Color(0xffFFBF50),
  ToastGravity gravity = ToastGravity.CENTER,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: gravity,
    backgroundColor: backgroundColor,
    textColor: const Color(0xff080884),
  );
}

showLongToast(
  String message, {
  Color backgroundColor = Colors.black,
  ToastGravity gravity = ToastGravity.CENTER,
}) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_LONG,
    gravity: gravity,
    backgroundColor: backgroundColor,
  );
}
