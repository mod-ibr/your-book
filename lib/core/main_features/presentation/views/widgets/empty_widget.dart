import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';

class EmptyWidget extends StatelessWidget {
  final String? label;
  final Widget? icon;
  final VoidCallback? onTap;
  final String? onTapText;

  const EmptyWidget({
    super.key,
    this.label,
    this.icon,
    this.onTap,
    this.onTapText,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        icon ??
            SvgPicture.asset(
              AssetsIcons.closedBook,
              width: size.width * 0.3,
              colorFilter: ColorFilter.mode(
                theme.colorScheme.surface,
                BlendMode.srcIn,
              ),
            ),
        Text(
          label ?? "",
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        if (onTap != null)
          ElevatedBtn(
            width: size.width*0.3,
            title: onTapText ?? "",
            onTap: onTap!,
          ),
      ],
    );
  }
}
