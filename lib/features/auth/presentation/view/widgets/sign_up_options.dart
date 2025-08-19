import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/app_router.dart';

class SignUpOptions extends StatelessWidget {
  const SignUpOptions({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
              child: Divider(
                thickness: 1,
                indent: 5,
                endIndent: 8,
                color: theme.colorScheme.onTertiary,
              ),
            ),
            Text(
              locale.orSignUpWith,
              style: theme.textTheme.titleSmall
                  ?.copyWith(color: theme.colorScheme.onTertiary),
            ),
            Flexible(
              child: Divider(
                thickness: 1,
                indent: 8,
                endIndent: 5,
                color: theme.colorScheme.onTertiary,
              ),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: IconButton(
            icon: Image.asset(
              AssetsImages.googleLogo,
              width: size.width * 0.12,
            ),
            onPressed: () {
              Navigator.of(context).pushReplacementNamed(kMainView);
            },
          ),
        ),
      ],
    );
  }
}
