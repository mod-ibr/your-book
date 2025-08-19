import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';
import 'profile_gender_radio_btn.dart';

class ChooseGenderProfile extends StatelessWidget {
  const ChooseGenderProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title text
        Text(
          locale.chooseGender,
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        // Gender Radio List
        GenderRadioBtnProfile(
            title: locale.male, genderGroupValue: GenderGroupValue.male),
        GenderRadioBtnProfile(
            title: locale.female, genderGroupValue: GenderGroupValue.female),
        GenderRadioBtnProfile(
            title: locale.notPreferredDisclosure,
            genderGroupValue: GenderGroupValue.none),
        // Controllers Buttons
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: ElevatedBtn(
            title: locale.done,
            width: size.width * 0.4,
            onTap: () => Navigator.pop(context),
          ),
        ),
      ],
    );
  }
}
