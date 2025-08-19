import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';

class ElevatedBtnFollow extends StatelessWidget {
  final bool isFollowed;
  final double elevation;
  final Function? onTap;
  final double? height;
  final bool isLoading;

  const ElevatedBtnFollow({
    super.key,
    this.elevation = 2,
    this.isFollowed = false,
    this.onTap,
    this.height,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);

    return SizedBox(
      height: size.height * 0.04,
      child: IgnorePointer(
        ignoring: isLoading,
        child: ElevatedButton(
          onPressed: onTap != null ? onTap!() : null,
          style: ElevatedButton.styleFrom(
              elevation: elevation,
              backgroundColor: theme.colorScheme.onPrimary,
              foregroundColor: theme.colorScheme.tertiary,
              side: BorderSide(color: theme.colorScheme.secondary, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10)),
          child: isLoading
              ? FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(
                      color: theme.colorScheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    children: [
                      Text(
                        isFollowed ? locale.following : locale.follow,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          color: theme.colorScheme.onSecondary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        isFollowed
                            ? Icons.remove_circle_outline
                            : Icons.add_circle_outline,
                        color: theme.colorScheme.secondary,
                      )
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
