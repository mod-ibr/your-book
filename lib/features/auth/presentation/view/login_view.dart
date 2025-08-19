import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_app_bar.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/login_form.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/login_options.dart';
import 'widgets/auth_top_bar.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final locale = getL10n(context);
    final theme = Theme.of(context);

    return WillPopScope(
      onWillPop: () async {
        Navigator.pushNamedAndRemoveUntil(
            context, kLanguageView, (route) => false);
        return true;
      },
      child: Scaffold(
        appBar: AppBarAuth(
          centerTitle: true,
          title: Image(
            image: const AssetImage(AssetsImages.appLogo),
            fit: BoxFit.scaleDown,
            height: size.height * 0.05,
          ),
          automaticallyImplyLeading: true,
          onImplyLeading: () => Navigator.pushNamedAndRemoveUntil(
              context, kLanguageView, (route) => false),
        ),
        body: ViewBody(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Title and sub-title:
                AuthTopBar(
                  title: locale.login,
                  subTitle: locale.connectWithFriends,
                ),
                const SizedBox(height: 20),
                const LoginForm(),
                const SizedBox(height: 20),
                const LoginOptions(),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => _navigateToSignUp(context),
                  child: SizedBox(
                    width: double.infinity,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "${locale.donotHaveAnAccount} ",
                        style: TextStyle(color: theme.colorScheme.onTertiary),
                        children: [
                          TextSpan(
                            text: locale.registerNow,
                            style: theme.textTheme.titleSmall
                                ?.copyWith(color: theme.colorScheme.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToSignUp(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(kSignUpView);
  }
}
