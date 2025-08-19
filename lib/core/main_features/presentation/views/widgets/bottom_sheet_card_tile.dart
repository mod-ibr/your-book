import 'package:flutter/material.dart';

class BottomSheetCardTile extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Function()? onTap;
  final bool isToRemove;
  const BottomSheetCardTile({
    super.key,
    required this.title,
    this.icon,
    this.onTap,
    this.isToRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return IgnorePointer(
      ignoring: onTap == null,
      child: InkWell(
        onTap: onTap,
        child: Card(
          color: theme.colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.width * 0.02,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: size.width * 0.1,
                  color: isToRemove
                      ? theme.colorScheme.error
                      : theme.colorScheme.primary,
                ),
                const SizedBox(width: 12.0),
                FittedBox(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isToRemove
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
