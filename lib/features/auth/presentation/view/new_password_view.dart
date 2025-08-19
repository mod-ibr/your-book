import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/state_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_app_bar.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_top_bar.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/new_password_form.dart';

class NewPasswordView extends StatelessWidget {
  const NewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final locale = getL10n(context);

    return Scaffold(
      appBar: AppBarAuth(
        centerTitle: true,
        title: Image(
          image: const AssetImage(AssetsImages.appLogo),
          fit: BoxFit.scaleDown,
          height: size.height * 0.05,
        ),
      ),
      body: ViewBody(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthForgetPassFailure) {
              return StateWidget(
                title: locale.passwordChangeFailed,
                btnLabel: locale.tryAgain,
                stateIcon: AssetsIcons.failure,
                onTaP: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, kResetPasswordView, (route) => false);
                },
              );
            } else if (state is AuthForgetPassSuccess) {
              return StateWidget(
                title: locale.passwordChangedSuccessfully,
                btnLabel: locale.login,
                onTaP: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, kLogInView, (route) => false);
                },
              );
            }
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Title and sub-title:
                  AuthTopBar(
                      title: locale.newPassword,
                      subTitle: locale.connectWithFriends),
                  const SizedBox(height: 20),
                  const NewPasswordForm(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
