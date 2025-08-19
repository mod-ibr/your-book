import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';

class ChooseBirthDateProfile extends StatelessWidget {
  const ChooseBirthDateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    final ProfileCubit profileCubit = getProfileCubit(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title text
        Text(
          locale.chooseYourBirthday,
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        // Birthday picker
        CalendarDatePicker2(
          config: CalendarDatePicker2Config(
            lastDate: DateTime(DateTime.now().year - 13),
          ),
          value: profileCubit.date,
          onValueChanged: (date) => profileCubit.date = date,
        ),
        // Controllers Buttons
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: ElevatedBtn(
            title: locale.done,
            width: size.width * 0.4,
            onTap: () {
              profileCubit.onDateChanged();
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }
}
