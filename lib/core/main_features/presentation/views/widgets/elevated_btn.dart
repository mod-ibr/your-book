import 'package:flutter/material.dart';

class ElevatedBtn extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final bool isFilled;
  final Color? borderColor;
  final double elevation;
  final Function onTap;
  final double? height;
  final double? width;
  final bool isLoading;

  const ElevatedBtn({
    super.key,
    required this.title,
    this.backgroundColor,
    this.isFilled = true,
    this.borderColor,
    this.elevation = 2,
    required this.onTap,
    this.height,
    this.width,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return SizedBox(
      height: size.height * 0.05,
      width: width ?? double.infinity,
      child: IgnorePointer(
        ignoring: isLoading,
        child: ElevatedButton(
          onPressed: () async {
            await _onPressed(context);
          },
          style: ElevatedButton.styleFrom(
            elevation: elevation,
            backgroundColor: isFilled
                ? backgroundColor ?? theme.colorScheme.primary
                : theme.colorScheme.onPrimary,
            foregroundColor:
                isFilled ? theme.colorScheme.tertiary : backgroundColor,
            side: isFilled
                ? BorderSide.none
                : BorderSide(color: theme.colorScheme.secondary, width: 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: isLoading
              ? FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(
                      color: isFilled
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
                )
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isFilled
                          ? borderColor ?? theme.colorScheme.onPrimary
                          : borderColor ?? theme.colorScheme.primary,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _onPressed(BuildContext context) async {
    onTap();
  }
}
