import 'package:flutter/material.dart';

class OnBoardingSliderModel extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  const OnBoardingSliderModel({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          flex: 2,
          child: Image.asset(image),
        ),
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.bottomCenter,
            child: FittedBox(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSecondary),
              ),
            ),
          ),
        ),
        Expanded(
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSecondary,
            ),
          ),
        )
      ],
    );
  }
}
