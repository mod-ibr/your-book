import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/arrow_btn.dart';

class AppBarAuth extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final bool automaticallyImplyLeading;
  final VoidCallback? onImplyLeading;
  final bool centerTitle;
  final List<Widget>? actions;
  final Color? backgroundColor;

  const AppBarAuth({
    super.key,
    this.centerTitle = false,
    required this.title,
    this.actions,
    this.automaticallyImplyLeading = false,
    this.onImplyLeading,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final preferencesCubit = getPreferencesCubit(context);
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
      centerTitle: centerTitle,
      title: title,
      actions: actions,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight * 1.05);
}
