import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_app_bar.dart';

class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.onPrimary,
      appBar: AppBarAuth(
        backgroundColor: theme.colorScheme.onPrimary,
        centerTitle: true,
        title: SvgPicture.asset(
          AssetsIcons.appLogoSvg,
          height: size.height * 0.05,
          colorFilter: ColorFilter.mode(
            theme.colorScheme.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: size.width * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            //Intro Text
            _buildTitleText(
              context: context,
              title: locale.welcomeToYourbook,
            ),
            Column(
              children: [
                _buildTitleText(
                  context: context,
                  isTitle: false,
                  title: locale.choosePreferredLang,
                ),
                const SizedBox(height: 10),
                //Language Flags
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  textDirection: TextDirection.ltr,
                  children: [
                    _buildLangFlag(isEn: true, context: context),
                    SizedBox(width: size.width * 0.1),
                    _buildLangFlag(isEn: false, context: context),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleText({
    required BuildContext context,
    required String title,
    bool isTitle = true,
  }) {
    final theme = Theme.of(context);

    return Text(
      title,
      textAlign: TextAlign.center,
      style: isTitle
          ? theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onSecondary, fontWeight: FontWeight.w700)
          : theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSecondary,
              fontWeight: FontWeight.w400),
    );
  }

  Widget _buildLangFlag({required bool isEn, required BuildContext context}) {
    final theme = Theme.of(context);
    final preferencesCubit = getPreferencesCubit(context);

    return InkWell(
      onTap: () {
        isEn
            ? preferencesCubit.setLocale("en")
            : preferencesCubit.setLocale("ar");
        Navigator.pushNamed(context, kOnBoardingView);
      },
      child: Column(
        children: [
          Image.asset(isEn ? AssetsImages.enLogo : AssetsImages.arLogo),
          Text(
            isEn ? "English" : "العربية",
            textAlign: TextAlign.center,
            style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSecondary,
                fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }
}
