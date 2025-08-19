import 'package:flutter/material.dart';

class NumbersContainerProfile extends StatelessWidget {
  final String title;
  final int number;
  const NumbersContainerProfile(
      {super.key, required this.title, required this.number});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size.width * 0.02),
        color: theme.colorScheme.onPrimaryContainer,
      ),
      padding: EdgeInsets.all(size.width * 0.01),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Text(
              number.toString(),
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
                height: 1,
              ),
            ),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
