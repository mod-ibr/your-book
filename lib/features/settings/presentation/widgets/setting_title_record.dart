import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class SettingTitleRecord extends StatelessWidget {
  const SettingTitleRecord(
      {Key? key, required this.title, this.icon, this.builtInIcon})
      : super(key: key);
  final String title;
  final String? icon;
  final IconData? builtInIcon;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          height: 42,
          width: 42,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: theme.colorScheme.secondary,
              borderRadius: BorderRadius.circular(10)),
          child: icon != null
              ? SvgPicture.asset(
                  icon!,
                  colorFilter: ColorFilter.mode(
                      theme.colorScheme.background, BlendMode.srcIn),
                )
              : Icon(
                  builtInIcon!,
                  color: theme.colorScheme.background,
                  size: 20,
                ),
        ),
        const Gap(20),
        Text(
          title,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
