import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';

void showAwesomeDialog(
  BuildContext context, {
  required String? title,
  required String? content,
  String? btnOkText,
  String? btnCancelText,
  Color? titleColor,
  DialogType? dialogType,
  Function()? btnCancelOnPress,
  Function()? btnOkOnPress,
  bool? dismissable,
}) {
  final theme = Theme.of(context);
  final locale = getL10n(context);
  AwesomeDialog(
    context: context,
    dialogType: dialogType!,
    animType: AnimType.rightSlide,
    title: title,
    desc: content,
    dialogBackgroundColor: theme.colorScheme.onPrimary,
    btnOkText: btnOkText ?? locale.ok,
    btnCancelText: btnCancelText ?? locale.cancel,
    btnCancelOnPress: btnCancelOnPress,
    btnOkOnPress: btnOkOnPress,
    dismissOnBackKeyPress: dismissable ?? true,
    dismissOnTouchOutside: dismissable ?? true,
    titleTextStyle: theme.textTheme.titleLarge?.copyWith(
      color: titleColor ?? theme.colorScheme.primary,
      fontWeight: FontWeight.w400,
    ),
    descTextStyle: theme.textTheme.titleMedium?.copyWith(
      color: titleColor ?? theme.colorScheme.primary,
      fontWeight: FontWeight.w400,
    ),
  ).show();
}

// void showCustomNdialog(
//   BuildContext context, {
//   String? title,
//   Color? titleColor,
//   String? content,
//   required List<Widget>? actions,
// }) {
//   final theme = Theme.of(context);

//   NDialog(
//     dialogStyle: title != null ? DialogStyle(titleDivider: true) : null,
//     title: title != null
//         ? Text(
//             title,
//             textAlign: TextAlign.center,
//             style: theme.textTheme.titleLarge?.copyWith(
//               color: titleColor ?? theme.colorScheme.secondary,
//               fontWeight: FontWeight.w400,
//             ),
//           )
//         : null,
//     content: content != null ? Text(content) : null,
//     actions: actions,
//   ).show(context);
// }

// void showCustomAlertDialog(
//   BuildContext context, {
//   String? title,
//   Color? titleColor,
//   String? content,
//   bool dismissable = true,
//   required List<Widget>? actions,
// }) {
//   final theme = Theme.of(context);

//   NAlertDialog(
//     dismissable: dismissable,
//     dialogStyle: title != null ? DialogStyle(titleDivider: true) : null,
//     title: title != null
//         ? Text(
//             title,
//             textAlign: TextAlign.center,
//             style: theme.textTheme.titleLarge?.copyWith(
//               color: titleColor ?? theme.colorScheme.error,
//               fontWeight: FontWeight.w400,
//             ),
//           )
//         : null,
//     content: content != null ? Text(content) : null,
//     actions: actions,
//   ).show(context);
// }
