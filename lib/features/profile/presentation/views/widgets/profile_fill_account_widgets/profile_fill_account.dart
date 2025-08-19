import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/features/auth/presentation/view/widgets/auth_otp_section.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_request.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_phone_number_txt_field.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../../../../core/utils/functions/dialogs.dart';
import '../../../../../auth/presentation/view/widgets/auth_top_bar.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';
import '../profile_image.dart';
import 'profile_slider_indicator.dart';
import 'profile_choose_birthday.dart';
import 'profile_choose_gender.dart';

class FillAccountProfile extends StatelessWidget {
  const FillAccountProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) => _handleProfileStates(context, state),
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const LoadingWidget();
        }
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Slider Indicator
              const SliderIndicatorProfile(),
              //Title and sub-title:
              AuthTopBar(
                  title: locale.fillAccount,
                  subTitle: locale.connectWithFriends),
              const SizedBox(height: 20),
              // Profile Image
              const Center(
                child: ProfileImage(),
              ),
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
    } else if (!profileCubit.isPhoneNumberVerified) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseVerifyYourPhoneNumber,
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
      name: null,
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

  void _handleProfileStates(BuildContext context, ProfileState state) {
    final ProfileCubit profileCubit = getProfileCubit(context);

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
      // get all interests and navigate to he next page
      profileCubit.pageController.nextPage(
          duration: const Duration(milliseconds: 200), curve: Curves.bounceIn);
      profileCubit.getAllInterests();
    }
  }

  void selectCountry(context) {
    final ProfileCubit profileCubit = getProfileCubit(context);

    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    final theme = Theme.of(context);
    showCountryPicker(
      context: context,
      useSafeArea: true,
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
          enabledBorder: OutlineInputBorder(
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
}
