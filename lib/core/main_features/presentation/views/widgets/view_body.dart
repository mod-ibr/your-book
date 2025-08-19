import 'package:flutter/material.dart';

class ViewBody extends StatelessWidget {
  final double? height;
  final Widget child;
  final bool applyPadding;

  final Color? backgroundColor;

  const ViewBody({
    super.key,
    required this.child,
    this.backgroundColor,
    this.height,
    this.applyPadding = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: applyPadding ? const EdgeInsets.all(10) : null,
      height: height ?? double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.colorScheme.onPrimary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: child,
    );
  }
}
