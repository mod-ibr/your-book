import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_count_down_timer.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class OtpSectionAuth extends StatefulWidget {
  final bool isForPhone;
  final void Function(String otpCode) onTap;
  const OtpSectionAuth({
    super.key,
    required this.onTap,
    required this.isForPhone,
  });

  @override
  State<OtpSectionAuth> createState() => _OtpSectionAuthState();
}

class _OtpSectionAuthState extends State<OtpSectionAuth> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context, listen: true);

    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!widget.isForPhone)
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: "${locale.checkYourEmail}  ",
                style: theme.textTheme.titleMedium
                    ?.copyWith(color: theme.colorScheme.onTertiary),
                children: const [
                  // TextSpan(
                  //   text: profileCubit.userGeneralInfo.userGeneralInfo.email,
                  //   style: theme.textTheme.titleMedium
                  //       ?.copyWith(color: theme.colorScheme.primary),
                  // ),
                ],
              ),
            ),
          const SizedBox(height: 10),

          Form(
            key: _formKey,
            child: Opacity(
              opacity: profileCubit.isOtpExpired ? 0.5 : 1,
              child: IgnorePointer(
                ignoring: profileCubit.isOtpExpired,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Pinput(
                    controller: otpController,
                    length: 6,
                    defaultPinTheme: PinTheme(
                      width: size.width * 0.2,
                      height: size.width * 0.14,
                      textStyle: theme.textTheme.titleLarge,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    showCursor: true,
                    validator: (s) {
                      return (s == null || s.isEmpty || s.length < 6)
                          ? locale.codeNotComplete
                          : null;
                    },
                    pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                    onCompleted: (pin) => debugPrint(pin),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (widget.isForPhone) const CountDownTimerAuth(),
          // sendAgain and Confirm button
          Opacity(
            opacity:
                (!profileCubit.isOtpExpired && widget.isForPhone) ? 0.2 : 1,
            child: IgnorePointer(
              ignoring: (!profileCubit.isOtpExpired && widget.isForPhone),
              child: Padding(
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
            ),
          ),
          // verify button
          Opacity(
            opacity: profileCubit.isOtpExpired ? 0.5 : 1,
            child: IgnorePointer(
              ignoring: profileCubit.isOtpExpired,
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  return ElevatedBtn(
                    title: locale.verify,
                    isLoading: state is ProfileLoading,
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        widget.onTap(otpController.text);
                      }
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _resendOtpCode(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);

    if (!widget.isForPhone) {
      profileCubit.sendEmailVerificationCode();
      // Pop the bottom sheet
      Navigator.pop(context);
    } else {
      //Resend the OTP code Again
      // Reset the timer
      profileCubit.resetOtp();
      if (mounted) {
        Navigator.pop(context);
      }
      if (profileCubit.getUserPhoneNumber != null) {
        profileCubit.phoneNumberSignUp(
            phoneNumber: profileCubit.getUserPhoneNumber!.phoneNumber!);
      }
    }

    log("Resend The OTP Code Again");
  }
}
