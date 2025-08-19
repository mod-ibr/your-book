import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBarBtnTab extends StatelessWidget {
  final String iconData;
  final String label;
  final bool isActive;
  const BottomNavBarBtnTab({
    super.key,
    required this.iconData,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          iconData,
          width: size.width * 0.06,
          colorFilter: ColorFilter.mode(
            isActive ? theme.colorScheme.primary : theme.colorScheme.surface,
            BlendMode.srcIn,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.titleSmall?.copyWith(
            color: isActive
                ? theme.colorScheme.primary
                : theme.colorScheme.surface,
          ),
        )
      ],
    );
  }
}
