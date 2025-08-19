import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_otp_section.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_request.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_choose_birthday.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_choose_gender.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_phone_number_txt_field.dart';

class EditProfileContent extends StatefulWidget {
  const EditProfileContent({super.key});

  @override
  State<EditProfileContent> createState() => _EditProfileContentState();
}

class _EditProfileContentState extends State<EditProfileContent> {
  late final TextEditingController fullNameController;
  final FocusNode fullNameFocusNode = FocusNode();
  void initUserDataFiled() {
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context);
    if (profileCubit.userGeneralInfo != null) {
      // Init Country
      profileCubit.country = CountryService().findByName(
          profileCubit.userGeneralInfo?.userGeneralInfo!.countryName);

      // Init phone number
      profileCubit.setUserPhoneNumber(
        number: PhoneNumber(
            phoneNumber:
                profileCubit.userGeneralInfo?.userGeneralInfo!.phone ?? "",
            dialCode:
                profileCubit.userGeneralInfo?.userGeneralInfo!.dialCode ?? ""),
      );
      // Init gender
      if (profileCubit.userGeneralInfo?.userGeneralInfo!.gender == 0) {
        profileCubit.genderGroupValue = GenderGroupValue.male;
        profileCubit.gender = locale.male;
      } else if (profileCubit.userGeneralInfo?.userGeneralInfo!.gender == 1) {
        profileCubit.genderGroupValue = GenderGroupValue.female;
        profileCubit.gender = locale.female;
      }

      // Init Birthday
      profileCubit.birthDate =
          profileCubit.userGeneralInfo?.userGeneralInfo!.birthDate;
    }
  }

  @override
  void initState() {
    fullNameController = TextEditingController(
      text: (getProfileCubit(context).userGeneralInfo?.userGeneralInfo?.name ??
          ""),
    );

    super.initState();
  }

  @override
  void didChangeDependencies() {
    initUserDataFiled();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context);
    final size = MediaQuery.sizeOf(context);
    log("country name :${CountryService().findByName(profileCubit.userGeneralInfo?.userGeneralInfo!.countryName)}");
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: _handleAuthStates,
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const LoadingWidget();
        }
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormFieldCustom(
                title: locale.fullName,
                hintText: locale.pleaseEnterName,
                controller: fullNameController,
                focusNode: fullNameFocusNode,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return locale.pleaseEnterName;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              // Country Field
              BottomSheetField(
                title: locale.country,
                hint: locale.chooseYourCountry,
                data: (profileCubit.country != null)
                    ? profileCubit.country!.name
                    : "",
                onTap: () => selectCountry(context),
              ),
              // Phone Number
              BottomSheetField(
                title: locale.phoneNumber,
                hint: locale.pleaseEnterPhone,
                data: (profileCubit.getUserPhoneNumber != null)
                    ? profileCubit.getUserPhoneNumber!.phoneNumber!
                    : "",
                onTap: () => showBottomSheetCustom(
                  context: context,
                  child: const PhoneNumberTxtFieldProfile(),
                ),
              ),
              // Gender Field
              BottomSheetField(
                title: locale.gender,
                hint: locale.chooseYourGender,
                data: profileCubit.gender,
                onTap: () => showBottomSheetCustom(
                  context: context,
                  child: const ChooseGenderProfile(),
                ),
              ),
              // Birth date Field
              BottomSheetField(
                title: locale.birthday,
                hint: locale.pleaseChooseYourBirthday,
                data: (profileCubit.birthDate == null ||
                        profileCubit.birthDate.toString().isEmpty)
                    ? ''
                    : profileCubit.birthDate!,
                onTap: () => showBottomSheetCustom(
                  context: context,
                  child: const ChooseBirthDateProfile(),
                ),
              ),

              // Next button
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                child: ElevatedBtn(
                  title: locale.next,
                  width: size.width * 0.4,
                  onTap: () => validate(context),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  void validate(context) {
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context);

    if (profileCubit.country == null ||
        profileCubit.getUserPhoneNumber == null ||
        profileCubit.genderGroupValue == null ||
        profileCubit.birthDate == null) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseFillData,
        dialogType: DialogType.warning,
        btnOkOnPress: () {},
      );
    } else {
      updateGeneralInfo(context);
    }
  }

  void updateGeneralInfo(context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    UpdateGeneralInfoRequest requestUpdateGeneralInfo =
        UpdateGeneralInfoRequest(
      profileImage: profileCubit.profileImageFile,
      name: (fullNameController.text.isNotEmpty)
          ? fullNameController.text
          : profileCubit.userGeneralInfo?.userGeneralInfo?.name ?? "",
      countryCode: (profileCubit.country != null)
          ? profileCubit.country!.phoneCode
          : "0",
      countryDialCode: (profileCubit.country != null)
          ? "+${profileCubit.country!.phoneCode}"
          : "+0",
      dialCode: profileCubit.getUserPhoneNumber?.dialCode,
      phone: profileCubit.getUserPhoneNumber?.parseNumber(),
      gender:
          profileCubit.genderGroupValue == GenderGroupValue.male ? "0" : "1",
      birthDate: profileCubit.birthDate ?? "",
      accountFormType: AccountFormType.update,
    );

    profileCubit.updateGeneralInfo(
        requestUpdateGeneralInfo: requestUpdateGeneralInfo);
  }

  void _handleAuthStates(BuildContext context, ProfileState state) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final locale = getL10n(context);

    log("State : $state");
    if (state is AuthPhoneNumberEntered) {
      showBottomSheetCustom(
        context: context,
        isDismissible: false,
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: OtpSectionAuth(
            isForPhone: true,
            onTap: (otpCode) => profileCubit.submitPhoneOTP(smsCode: otpCode),
          ),
        ),
      );
    }
    if (state is AuthPhoneRegistered) {
      Navigator.pop(context);
    }
    if (state is ProfileUpdateGeneralInfoSuccess) {
      updateData(context);
      Navigator.pop(context);
    }
    if (state is ProfileFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);

      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }

  void selectCountry(context) {
    final ProfileCubit profileCubit = getProfileCubit(context);

    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    final theme = Theme.of(context);
    showCountryPicker(
      context: context,
      countryListTheme: CountryListThemeData(
        borderRadius: BorderRadius.circular(10),
        flagSize: size.width * 0.08,
        inputDecoration: InputDecoration(
          suffixIcon: const Icon(Icons.search),
          hintText: locale.chooseYourCountry,
          hintStyle: theme.textTheme.labelLarge
              ?.copyWith(color: theme.colorScheme.surface),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: theme.colorScheme.surface),
            borderRadius: BorderRadius.circular(4),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: theme.colorScheme.primary),
            borderRadius: BorderRadius.circular(4),
          ),
          contentPadding: const EdgeInsetsDirectional.symmetric(
              vertical: 10, horizontal: 20),
        ),
      ),
      onSelect: (country) => profileCubit.setCountry = country,
    );
  }

  void updateData(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final BookCubit bookCubit = getBookCubit(context);
    profileCubit.getGeneralInfo();
    bookCubit
      ..getBooks()
      ..getUserCategories();
  }
}
