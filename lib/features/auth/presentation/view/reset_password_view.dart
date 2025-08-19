import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_app_bar.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_reset_method_radio_btn.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_top_bar.dart';
import '../../../../core/utils/functions/dialogs.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController verificationController = TextEditingController();

  @override
  void dispose() {
    verificationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final locale = getL10n(context);
    final authCubit = getAuthCubit(context, listen: true);

    return Scaffold(
      appBar: AppBarAuth(
        centerTitle: true,
        title: Image(
          image: const AssetImage(AssetsImages.appLogo),
          fit: BoxFit.scaleDown,
          height: size.height * 0.05,
        ),
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Title and sub-title TopBar
                AuthTopBar(
                  title: locale.resetPassword,
                  subTitle: locale.selectVerificationMethod,
                ),

                //ٌReset Radio buttons
                ResetMethodRadioBtnAuth(
                  resetMethodGroupValue: ResetMethodGroupValue.email,
                  title: locale.usingEmail,
                ),
                //? Uncomment it when the Phone reset method Completed from Backend
                // ResetMethodRadioBtnAuth(
                //   resetMethodGroupValue: ResetMethodGroupValue.phone,
                //   title: locale.usingPhone,
                // ),

                //Email Or Phone Text Field
                TextFormFieldCustom(
                  title: (authCubit.resetMethodGroupValue ==
                          ResetMethodGroupValue.email)
                      ? locale.emailAddress
                      : locale.phoneNumber,
                  hintText: (authCubit.resetMethodGroupValue ==
                          ResetMethodGroupValue.email)
                      ? locale.pleaseEnterEmail
                      : locale.pleaseEnterPhone,
                  controller: verificationController,
                  validator: (value) => _validateEmailOrPass(context, value),
                ),

                // Send Button
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Align(
                    alignment: Alignment.center,
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        _handleAuthStates(context, state);
                      },
                      builder: (context, state) {
                        return ElevatedBtn(
                          isLoading: state is AuthLoading,
                          title: locale.send,
                          width: size.width * 0.4,
                          onTap: () => _validateForm(),
                        );
                      },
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

  String? _validateEmailOrPass(BuildContext context, value) {
    final locale = getL10n(context);
    final authCubit = getAuthCubit(context);
    final regex = RegExp(emailRegex);
    if (value == null || value.isEmpty) {
      if (authCubit.resetMethodGroupValue == ResetMethodGroupValue.email &&
          !regex.hasMatch(value)) {
        return locale.pleaseEnterEmail;
      }
      return locale.pleaseEnterPhone;
    }
    return null;
  }

  /// Currently, password reset only uses email and the process is done via an email sent to the email entered
  void _validateForm() async {
    if (_formKey.currentState!.validate()) {
      //? Uncomment it when the backend adding reset password using phone
      /*
      getAuthCubit(context).isOtpExpired = false;
      Navigator.pushNamed(context, kOtpView);
       */

      final authCubit = getAuthCubit(context);
      await authCubit.resetPasswordUsingEmail(
          email: verificationController.text);
    }
  }

  void _handleAuthStates(BuildContext context, AuthState state) {
    final locale = getL10n(context);

    if (state is AuthResetPasswordSuccess) {
      showAwesomeDialog(
        context,
        title: locale.success,
        content: locale.passwordResetSuccess,
        dialogType: DialogType.success,
        btnOkText: locale.login,
        btnOkOnPress: () => Navigator.pushNamedAndRemoveUntil(
            context, kLogInView, (route) => false),
        dismissable: false,
      );
    }
  }
}
