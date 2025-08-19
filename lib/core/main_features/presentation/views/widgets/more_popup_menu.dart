import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/select_language_card.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';

class MorePopupMenu extends StatelessWidget {
  const MorePopupMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final preferencesCubit = getPreferencesCubit(context);

    return PopupMenuButton<int>(
      itemBuilder: (context) => [
        // To change Language
        PopupMenuItem(
          value: 2,
          child: Text(
            locale.appLanguage,
            style: theme.textTheme.titleMedium
                ?.copyWith(color: theme.colorScheme.onSecondary),
          ),
          onTap: () => showBottomSheetCustom(
              context: context,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title text
                  Text(
                    locale.chooseCategory,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  SelectLanguageCard(
                    title: locale.arabic,
                    flag: AssetsImages.arLogo,
                    isSelected: preferencesCubit.getLocaleFromCache() == 'ar',
                    onTap: () => preferencesCubit.setLocale("ar"),
                  ),
                  SelectLanguageCard(
                    title: locale.english,
                    flag: AssetsImages.enLogo,
                    isSelected: preferencesCubit.getLocaleFromCache() == 'en',
                    onTap: () => preferencesCubit.setLocale("en"),
                  )
                ],
              )),
        ),

        // To log Out
        PopupMenuItem(
          value: 1,
          child: Text(
            locale.logOut,
            style: theme.textTheme.titleMedium
                ?.copyWith(color: theme.colorScheme.error),
          ),
          onTap: () {
            Navigator.pushNamedAndRemoveUntil(
                context, kLanguageView, (route) => false);
            getAuthCubit(context).logoutUser();
          },
        ),
      ],
      elevation: 2,
    );
  }
}
