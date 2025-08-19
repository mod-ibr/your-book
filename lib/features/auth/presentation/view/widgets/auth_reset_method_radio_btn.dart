import 'package:flutter/material.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';

class ResetMethodRadioBtnAuth extends StatelessWidget {
  final String title;
  final ResetMethodGroupValue resetMethodGroupValue;
  const ResetMethodRadioBtnAuth({
    super.key,
    required this.title,
    required this.resetMethodGroupValue,
  });

  @override
  Widget build(BuildContext context) {
    final authCubit = getAuthCubit(context, listen: true);

    return RadioListTile(
      title: Text(title),
      value: resetMethodGroupValue,
      contentPadding: EdgeInsets.zero,
      groupValue: authCubit.resetMethodGroupValue,
      onChanged: (value) {
        authCubit.changeVerificationMethod(value!);
      },
    );
  }
}
