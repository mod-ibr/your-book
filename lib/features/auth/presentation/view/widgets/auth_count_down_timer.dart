import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class CountDownTimerAuth extends StatefulWidget {
  const CountDownTimerAuth({super.key});

  @override
  State<CountDownTimerAuth> createState() => _CountDownTimerAuthState();
}

class _CountDownTimerAuthState extends State<CountDownTimerAuth> {
  int minutes = 1;
  int seconds = 0;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final locale = getL10n(context);
    final theme = Theme.of(context);

    String formattedTime =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                profileCubit.isOtpExpired
                    ? locale.expiredOtp
                    : locale.codeExpiresIn,
                style: theme.textTheme.bodyLarge?.copyWith(
                    color: profileCubit.isOtpExpired
                        ? theme.colorScheme.error
                        : null),
              ),
              const SizedBox(width: 6),
              if (!profileCubit.isOtpExpired)
                Text(
                  formattedTime,
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600),
                ),
            ],
          ),
        );
      },
    );
  }

  void startTimer() {
    final ProfileCubit profileCubit = getProfileCubit(context);
    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (seconds == 0) {
          if (minutes == 0) {
            // Timer expired
            timer.cancel();
            profileCubit.expireOtp();
            log("OTP Expired!");
          } else {
            // Decrease the minute when seconds reach 0
            setState(() {
              minutes--;
              seconds = 59;
            });
          }
        } else {
          // Decrease the seconds
          setState(() {
            seconds--;
          });
        }
      },
    );
  }
}
