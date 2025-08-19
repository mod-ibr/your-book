import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/utils/functions/hide_system_ui.dart';

class AuthBtnOnBoarding extends StatelessWidget {
  final String title;
  final bool isFilled;
  final Function onTap;

  const AuthBtnOnBoarding({
    super.key,
    required this.title,
    this.isFilled = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final preferencesCubit = getPreferencesCubit(context);

    return ElevatedButton(
      onPressed: () {
        preferencesCubit.setLandingViewed();
        onTap();
        hideSystemUI();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isFilled ? theme.colorScheme.primary : theme.colorScheme.onPrimary,
        side: isFilled
            ? BorderSide(color: theme.colorScheme.onPrimary, width: 1)
            : BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      child: SizedBox(
        height: double.infinity,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isFilled
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
