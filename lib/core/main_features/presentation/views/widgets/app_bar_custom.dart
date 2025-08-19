import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/arrow_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/more_popup_menu.dart';

class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final double? height;
  final bool automaticallyImplyLeading;
  final bool centerTitle;
  final bool isMoreShow;
  final Function? onImplyLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color ?titleColor;

  const AppBarCustom({
    super.key,
    this.title,
    this.actions,
    this.automaticallyImplyLeading = false,
    this.centerTitle = false,
    this.onImplyLeading,
    this.backgroundColor,
    this.height,
    this.isMoreShow = false,
  this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final preferencesCubit = getPreferencesCubit(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return AppBar(
      backgroundColor: backgroundColor ?? theme.colorScheme.primary,
      automaticallyImplyLeading: automaticallyImplyLeading,
      leading: automaticallyImplyLeading
          ? Padding(
              padding: const EdgeInsets.all(10),
              child: ArrowBtn(
                isLeft: (preferencesCubit.locale.languageCode == 'en'),
                isFiled: true,
                onTap: onImplyLeading ?? () => Navigator.of(context).pop(),
              ),
            )
          : null,
      centerTitle: title != null ? centerTitle : false,
      title: title != null
          ? Text(
              title!,
              style: theme.textTheme.titleLarge?.copyWith(
                color: titleColor ?? theme.colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            )
          : SvgPicture.asset(
              AssetsIcons.appLogoSvg,
              width: size.width * 0.34,
            ),
      actions: [
        if (actions != null) ...actions!,
        if (isMoreShow) const MorePopupMenu(),
      ],
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? kToolbarHeight);
}
