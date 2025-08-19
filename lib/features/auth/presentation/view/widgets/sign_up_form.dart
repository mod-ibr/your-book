import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/auth/data/model/request_register.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/secure_text_form_field.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final FocusNode fullNameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  bool _isTermsChecked = false;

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
            title: locale.fullName,
            hintText: locale.pleaseEnterName,
            controller: fullNameController,
            focusNode: fullNameFocusNode,
            nextFocusNode: emailFocusNode,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return locale.pleaseEnterName;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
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
            nextFocusNode: confirmPasswordFocusNode,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return locale.plzEnterValidPass;
              } else if (!passwordRegex.hasMatch(value)) {
                return locale.plzEnterStrongPass;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          SecureTextFormField(
            title: locale.confirmPassword,
            hintText: locale.renterYourPassword,
            controller: confirmPasswordController,
            focusNode: confirmPasswordFocusNode,
            validator: (value) {
              if (value == null || value.isEmpty || value.length < 8) {
                return locale.plzEnterValidPass;
              } else if (confirmPasswordController.value !=
                  passwordController.value) {
                return locale.passwordsNotMatch;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Checkbox(
                value: _isTermsChecked,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: theme.colorScheme.primary),
                  borderRadius: BorderRadius.circular(4),
                ),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _isTermsChecked = value;
                    });
                  }
                },
              ),
              GestureDetector(
                onTap: () => navigateToTermsAndPolicy(),
                child: RichText(
                  text: TextSpan(
                    text: "${locale.accept} ",
                    style: TextStyle(color: theme.colorScheme.onTertiary),
                    children: [
                      TextSpan(
                        text: locale.termsOfService,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(text: " ${locale.and} "),
                      TextSpan(
                        text: locale.privacyPolicy,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              _handleAuthStates(context, state);
            },
            builder: (context, state) {
              return ElevatedBtn(
                isLoading: state is AuthLoading,
                width: size.width * 0.4,
                title: locale.signUp.toUpperCase(),
                onTap: () => _validateForm(context),
              );
            },
          ),
        ],
      ),
    );
  }

  void _handleAuthStates(BuildContext context, AuthState state) {
    final locale = getL10n(context);

    if (state is AuthRegistered) {
      showAwesomeDialog(
        context,
        title: locale.success,
        content: locale.registeredSuccessfully,
        dialogType: DialogType.success,
        btnOkText: locale.login,
        dismissable: false,
        btnOkOnPress: () =>
            Navigator.of(context).pushReplacementNamed(kLogInView),
      );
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

  void _validateForm(BuildContext context) async {
    final locale = getL10n(context);
    final authCubit = getAuthCubit(context);

    if (_formKey.currentState!.validate()) {
      if (!_isTermsChecked) {
        showAwesomeDialog(
          context,
          title: locale.warning,
          content: locale.termsAndPrivacyNotAccepted,
          dialogType: DialogType.warning,
          btnOkOnPress: () {},
        );
        return;
      }
      _formKey.currentState!.save();
      //Success, so call api
      log("User name :${fullNameController.text}");
      await authCubit.registerUser(
        requestRegisterData: RequestRegister(
          email: emailController.text,
          password: passwordController.text,
          name: fullNameController.text,
          passwordConfirmation: confirmPasswordController.text,
        ),
      );
    }
  }

  void navigateToTermsAndPolicy() {}
}
