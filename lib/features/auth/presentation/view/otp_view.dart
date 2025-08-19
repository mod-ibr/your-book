import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_app_bar.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_otp_section.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_top_bar.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context, listen: true);
    final authCubit = getAuthCubit(context, listen: true);

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBarAuth(
        centerTitle: true,
        automaticallyImplyLeading: true,
        title: Image(
          image: const AssetImage(AssetsImages.appLogo),
          fit: BoxFit.scaleDown,
          height: size.height * 0.05,
        ),
      ),
      body: ViewBody(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Title and sub-title TopBar
              AuthTopBar(
                title: locale.verificationCode,
                subTitle: (authCubit.resetMethodGroupValue ==
                        ResetMethodGroupValue.email)
                    ? locale.verificationCodeSentToEmail
                    : locale.verificationCodeSentToPhone,
              ),
              //ٌ OTP section
              Container(
                padding: const EdgeInsetsDirectional.only(top: 8),
                alignment: Alignment.center,
                child: OtpSectionAuth(
                  isForPhone: true,
                  onTap: (otpCode) {},
                ),
              ),
              // sendAgain and Confirm button
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 25),
                child: GestureDetector(
                  onTap: () => _resendOtpCode(context),
                  child: SizedBox(
                    width: double.infinity,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: "${locale.didNotReceiveCode}  ",
                        style: TextStyle(color: theme.colorScheme.onTertiary),
                        children: [
                          TextSpan(
                            text: locale.sendAgain,
                            style: theme.textTheme.titleSmall
                                ?.copyWith(color: theme.colorScheme.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: IgnorePointer(
                  ignoring: profileCubit.isOtpExpired,
                  child: ElevatedBtn(
                    title: locale.confirm,
                    width: size.width * 0.4,
                    backgroundColor: (profileCubit.isOtpExpired)
                        ? theme.colorScheme.surface
                        : null,
                    onTap: () {
                      log("Verify The OTP Code");
                      // Verify The OTP Code then Navigate to New password view if OTP verified else show any significant message
                      Navigator.pushReplacementNamed(context, kNewPasswordView);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _resendOtpCode(BuildContext context) {
    //Resend the OTP cde Again
    log("Resend The OTP Code Again");
  }
}
