import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';

class DoneCancelButton extends StatelessWidget {
  const DoneCancelButton(
      {Key? key, required this.onDone, required this.onCancel})
      : super(key: key);
  final void Function() onDone;
  final void Function() onCancel;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // done button
        InkWell(
          onTap: onDone,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: theme.colorScheme.primary,
            ),
            child: Text(
              locale.done.toUpperCase(),
              style: theme.textTheme.bodySmall!
                  .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(width: 20),
        // cancel button
        InkWell(
          onTap: onCancel,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: theme.colorScheme.background,
                border: Border.all(
                  color: theme.colorScheme.secondary,
                )),
            child: Text(
              locale.cancel.toUpperCase(),
              style: theme.textTheme.bodySmall!
                  .copyWith(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
