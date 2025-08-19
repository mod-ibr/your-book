import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/auth/data/model/request_login.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_otp_section.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/secure_text_form_field.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final locale = getL10n(context);

    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormFieldCustom(
            title: locale.emailAddress,
            hintText: locale.pleaseEnterEmail,
            controller: emailController,
            focusNode: emailFocusNode,
            nextFocusNode: passwordFocusNode,
            validator: (value) {
              final regex = RegExp(emailRegex);
              if (value == null || value.isEmpty || !regex.hasMatch(value)) {
                return locale.pleaseEnterEmail;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          SecureTextFormField(
            title: locale.password,
            hintText: locale.pleaseEnterPassword,
            controller: passwordController,
            focusNode: passwordFocusNode,
            validator: (value) {
              if (value == null || value.isEmpty || value.length < 8) {
                return locale.plzEnterValidPass;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(kResetPasswordView);
              },
              child: Text(
                locale.forgetPassword,
                style: TextStyle(color: theme.colorScheme.onTertiary),
              ),
            ),
          ),
          const SizedBox(height: 15),
          BlocListener<ProfileCubit, ProfileState>(
            listener: (context, state) => _handleProfileStates(context, state),
            child: BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) => _handleAuthStates(context, state),
              builder: (context, state) => ElevatedBtn(
                isLoading: state is AuthLoading,
                width: size.width * 0.4,
                title: locale.login.toUpperCase(),
                onTap: () => _validateForm(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAuthStates(BuildContext context, AuthState state) {
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context);

    if (state is AuthLoggedIn) {
      profileCubit.getGeneralInfo();
    } else if (state is AuthFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);
      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }

  void _handleProfileStates(BuildContext context, ProfileState state) {
    final locale = getL10n(context);

    final profileCubit = getProfileCubit(context);
    if (state is ProfileGetGeneralInfoSuccess) {
      if (state.response.userGeneralInfo?.emailVerifiedAt == null) {
        _showVerifyAccountBottomSheet();
      } else if (state.response.userGeneralInfo?.accountUpdated == 0) {
        Navigator.pushNamed(context, kAccountSetupView);
      } else {
        Navigator.pushNamedAndRemoveUntil(context, kMainView, (route) => false);
      }
    }
    if (state is AuthEmailVerified) {
      Navigator.pushNamedAndRemoveUntil(context, kMainView, (route) => false);
    } else if (state is AuthEmailVerificationCodeSent) {
      showAwesomeDialog(
        context,
        title: locale.success,
        content: locale.codeSent,
        dialogType: DialogType.success,
        btnOkText: locale.ok,
        btnOkOnPress: () {},
      );
      profileCubit.getGeneralInfo();
    } else if (state is ProfileFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);
      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }

  void _validateForm(BuildContext context) async {
    final authCubit = getAuthCubit(context);

    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      await authCubit.loginUser(
        requestLoginData: RequestLogin(
          username: emailController.text,
          password: passwordController.text,
        ),
      );
    }
  }

  void _showVerifyAccountBottomSheet() {
    log("Verify your account");
    showBottomSheetCustom(
      context: context,
      isDismissible: false,
      child: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: OtpSectionAuth(
          isForPhone: false,
          onTap: (otpCode) {
            log("otp : $otpCode");
            getProfileCubit(context).verifyEmailByOtp(otpCode: otpCode);
          },
        ),
      ),
    );
  }
}
