import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/error_custom_widget.dart';

class ErrorView extends StatelessWidget {
  final String? title;
  final String? error;
  const ErrorView({super.key, this.error, this.title});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    return Scaffold(
      body: ErrorCustomWidget(
        title: title ?? locale.unknownError,
        error: error ?? locale.tryAgainLater,
      ),
    );
  }
}
