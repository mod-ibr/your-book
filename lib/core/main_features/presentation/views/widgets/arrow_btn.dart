import 'package:flutter/material.dart';

class ArrowBtn extends StatelessWidget {
  final bool isLeft, isFiled;
  final Function onTap;

  const ArrowBtn(
      {super.key,
      required this.isLeft,
      required this.isFiled,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: InkWell(
        onTap: () => onTap(),
        child: Container(
          width: size.width * 0.12,
          height: size.width * 0.12,
          decoration: BoxDecoration(
            color: isFiled ? theme.colorScheme.onPrimary : null,
            border: isFiled
                ? null
                : Border.all(color: theme.colorScheme.primary, width: 1.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: isLeft
              ? Icon(
                  Icons.arrow_back_ios_new,
                  color: theme.colorScheme.primary,
                )
              : Icon(
                  Icons.arrow_forward_ios,
                  color: theme.colorScheme.primary,
                ),
        ),
      ),
    );
  }
}
