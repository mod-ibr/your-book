import 'package:flutter/material.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class GenderRadioBtnProfile extends StatelessWidget {
  final String title;
  final GenderGroupValue genderGroupValue;
  const GenderRadioBtnProfile({
    super.key,
    required this.title,
    required this.genderGroupValue,
  });

  @override
  Widget build(BuildContext context) {
    final profileCubit = getProfileCubit(context, listen: true);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        color: (genderGroupValue == profileCubit.genderGroupValue)
            ? theme.colorScheme.shadow
            : theme.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: theme.colorScheme.primary,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
        elevation: 5.0,
        child: RadioListTile(
          title: Text(title),
          value: genderGroupValue,
          contentPadding: EdgeInsets.zero,
          groupValue: profileCubit.genderGroupValue,
          onChanged: (value) {
            profileCubit.changeGender(
                selectedGenderGroupValue: value!, genderValue: title);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
