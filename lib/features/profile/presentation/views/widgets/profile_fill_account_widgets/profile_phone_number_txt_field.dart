import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class PhoneNumberTxtFieldProfile extends StatefulWidget {
  const PhoneNumberTxtFieldProfile({super.key});

  @override
  State<PhoneNumberTxtFieldProfile> createState() =>
      _PhoneNumberTxtFieldProfileState();
}

class _PhoneNumberTxtFieldProfileState
    extends State<PhoneNumberTxtFieldProfile> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController phoneNumberController = TextEditingController();
  PhoneNumber number = PhoneNumber(isoCode: 'SA');
  @override
  void dispose() {
    phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title text
          Text(
            locale.phoneNumber,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: size.height * 0.015),
          // data fields
          Directionality(
            textDirection: TextDirection.ltr,
            child: Form(
              key: _formKey,
              child: InternationalPhoneNumberInput(
                autoFocus: true,
                locale: getPreferencesCubit(context).getLocaleFromCache(),
                scrollPadding: EdgeInsets.only(
                  bottom: MediaQuery.viewInsetsOf(context).bottom,
                ),
                hintText: locale.phoneNumber,
                onInputChanged: (PhoneNumber number) {
                  this.number = number;
                },
                validator: (value) {
                  if (value == null || value.isEmpty || value.length > 14) {
                    return locale.inValidPhoneNumberFailureMessage;
                  }
                  return null;
                },
                selectorConfig: const SelectorConfig(
                    selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                    useBottomSheetSafeArea: true,
                    useEmoji: true),
                searchBoxDecoration: InputDecoration(
                  hintText: locale.pleaseEnterDialCountry,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: theme.colorScheme.surface),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.disabled,
                selectorTextStyle: const TextStyle(color: Colors.black),
                initialValue: number,
                textFieldController: phoneNumberController,
                formatInput: true,
                keyboardType: const TextInputType.numberWithOptions(
                    signed: true, decimal: true),
                inputBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: theme.colorScheme.surface),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.04),
          // Controllers Buttons
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                  child: ElevatedBtn(
                    title: locale.verify,
                    onTap: () {
                      _submitForm();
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
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    final ProfileCubit profileCubit = getProfileCubit(context);
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context);
      _formKey.currentState!.save();
      log("Phone number: ${phoneNumberController.text}");
      log("Phone number: ${number.phoneNumber}");
      profileCubit.setUserPhoneNumber(number: number);
      profileCubit.phoneNumberSignUp(
          phoneNumber: number.phoneNumber.toString());
    } else {
      debugPrint('INVALID!');
    }
  }
}
