import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';

class AddingNewInterestProfile extends StatefulWidget {
  const AddingNewInterestProfile({super.key});

  @override
  State<AddingNewInterestProfile> createState() =>
      _AddingNewInterestProfileState();
}

class _AddingNewInterestProfileState extends State<AddingNewInterestProfile> {
  TextEditingController newInterestController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final ProfileCubit profileCubit = getProfileCubit(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title text
        Text(
          locale.addNewInterest,
          style:
              theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        // TextFiled For new Interest
        Padding(
          padding: EdgeInsets.symmetric(vertical: size.height * 0.04),
          child: TextFormFieldCustom(
            title: "",
            hintText: locale.enterYourInterests,
            controller: newInterestController,
          ),
        ),

        // Controllers Buttons
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                child: ElevatedBtn(
                  title: locale.done,
                  onTap: () {
                    profileCubit.addingNewInterest();
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                child: ElevatedBtn(
                  title: locale.cancel,
                  isFilled: false,
                  onTap: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
