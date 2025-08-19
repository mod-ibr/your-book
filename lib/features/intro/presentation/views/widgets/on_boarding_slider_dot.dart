import 'package:flutter/material.dart';

class SliderDotOnBoarding extends StatelessWidget {
  final double width;
  final bool isFilled;
  const SliderDotOnBoarding(
      {super.key, required this.width, required this.isFilled});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 10,
      width: width,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isFilled
            ? theme.colorScheme.primary
            : theme.colorScheme.primary.withOpacity(0.4),
      ),
    );
  }
}
