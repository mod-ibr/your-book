import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    return Dialog(
      alignment: Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        margin: const EdgeInsets.all(16.0),
        padding: const EdgeInsets.all(16.0),
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.onPrimary,
          borderRadius: BorderRadius.circular(size.width * 0.04),
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 5,
            ),
            CircularProgressIndicator(
              valueColor:
                  AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
            ),
            SizedBox(width: size.width * 0.06),
            Text(
              locale.loading,
              style: theme.textTheme.titleLarge
                  ?.copyWith(color: theme.colorScheme.primary),
            )
          ],
        ),
      ),
    );
  }
}
