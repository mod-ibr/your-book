import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/secure_text_form_field.dart';

class NewPasswordForm extends StatefulWidget {
  const NewPasswordForm({super.key});

  @override
  State<NewPasswordForm> createState() => _NewPasswordFormState();
}

class _NewPasswordFormState extends State<NewPasswordForm> {
  final _formKey = GlobalKey<FormState>();

  final passwordController = TextEditingController();
  final reEnterPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final size = MediaQuery.of(context).size;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          SecureTextFormField(
            title: locale.password,
            hintText: locale.pleaseEnterPassword,
            controller: passwordController,
            validator: (value) {
              if (value == null || value.isEmpty || value.length < 8) {
                return locale.plzEnterValidPass;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          SecureTextFormField(
            title: locale.confirmPassword,
            hintText: locale.renterYourPassword,
            controller: reEnterPasswordController,
            validator: (value) {
              if (value == null || value.isEmpty || value.length < 8) {
                return locale.plzEnterValidPass;
              } else if (reEnterPasswordController.value !=
                  passwordController.value) {
                return locale.passwordsNotMatch;
              }
              return null;
            },
          ),
          const SizedBox(height: 15),
          ElevatedBtn(
            width: size.width * 0.4,
            title: locale.confirm.toUpperCase(),
            onTap: () => _validateForm(context, locale),
          ),
        ],
      ),
    );
  }

  void _validateForm(BuildContext context, AppLocalizations locale) {
    final authCubit = getAuthCubit(context);
    if (_formKey.currentState!.validate()) {
      //Change the New Password state to show the state Widget if success or Failure
      authCubit.changeNewPassState(NewPasswordState.success);
    }
  }
}
