import 'dart:developer';
import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/profile/data/models/get_blocked_list_response.dart';
import 'package:yourbook/features/profile/data/models/get_friends_list_response/get_friends_list_response.dart';
import 'package:yourbook/features/profile/data/models/get_general_info_response/get_general_info_response.dart';
import 'package:yourbook/features/profile/data/models/get_interests_model_response/get_interests_model_response.dart';
import 'package:yourbook/features/profile/data/models/get_top_accounts_response/get_top_accounts_response.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_request.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_response/update_general_info_response.dart';
import 'package:yourbook/features/profile/data/models/update_user_interests_request.dart';
import 'package:yourbook/features/profile/data/repo/profile_repo.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_choose_interests.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_fill_account.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_follow_top_accounts.dart';

import '../../../../../core/network/network_connection_checker.dart';

part 'profile_state.dart';

enum PickImageFrom { gallery, camera }

enum AccountFormType { register, update }

enum GenderGroupValue { male, female, none }

enum ProfileSettingPopUpTypes {
  privacy,
  activity,
  language,
  notification,
  theme,
  storyType,
  noBody
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo profileRepo;
  final PreferencesCubit preferenceCubit;
  final NetworkConnectionChecker networkConnectionChecker;

  ProfileCubit({
    required this.profileRepo,
    required this.preferenceCubit,
    required this.networkConnectionChecker,
  }) : super(ProfileInitial());

  //* For API calls

// Phone Number API call
  String verificationId = "";
  Future<void> phoneNumberSignUp({required String phoneNumber}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.phoneNumberSignUp(
          completePhoneNumber: phoneNumber,
          verificationFailed: _verificationFailed,
          codeSent: _codeSent);
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (responseUserData) async {},
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  void _verificationFailed(FirebaseAuthException exception) {
    log('Verification Failed : ${exception.toString()}');

    if (exception.code == 'invalid-phone-number') {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: FirebaseExceptions.invalidPhoneNumber,
          ),
        ),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: FirebaseExceptions.unknowingExpCode,
          ),
        ),
      );
    }
  }

  void _codeSent(String verificationId, int? resendToken) {
    this.verificationId = verificationId;
    log('code Sent');
    emit(AuthPhoneNumberEntered());
  }

  Future<void> submitPhoneOTP({required String smsCode}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());
      var result = await profileRepo.submitOTP(
          smsCode: smsCode, verificationId: verificationId);

      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (responseUserData) async {
          isPhoneNumberVerified = true;
          emit(AuthPhoneRegistered());
        },
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// For Email verification
  Future<void> sendEmailVerificationCode() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.sendEmailVerificationCode(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(AuthEmailVerificationCodeSent()),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> verifyEmailByOtp({required String otpCode}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.verifyEmailByOtp(
        accessToken: preferenceCubit.userToken.toString(),
        otpCode: otpCode,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(AuthEmailVerified()),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Update General Info API call
  Future<void> updateGeneralInfo(
      {required UpdateGeneralInfoRequest requestUpdateGeneralInfo}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.updateGeneralInfo(
        accessToken: preferenceCubit.userToken.toString(),
        requestUpdateGeneralInfo: requestUpdateGeneralInfo,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(ProfileUpdateGeneralInfoSuccess(response: response)),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Get General Info API call
  GetGeneralInfoResponse? userGeneralInfo;
  Future<void> getGeneralInfo() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileGetGeneralInfoLoading());

      var result = await profileRepo.getGeneralInfo(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) async {
          userGeneralInfo = response;
          await preferenceCubit.saveIsUserDataCompleted(
              (response.userGeneralInfo?.accountUpdated == 1) ? true : false);

          emit(ProfileGetGeneralInfoSuccess(response: response));
        },
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Get User Interests API call
  Future<void> getUserInterests() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.getUserInterests(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(ProfileGetInterestsSuccess(response: response)),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Get All Interests API call
  Future<void> getAllInterests() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());
      var result = await profileRepo.getAllInterests(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(ProfileGetInterestsSuccess(response: response)),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Update user interests API call
  Future<void> updateUserInterests({
    required UpdateUserInterestsRequest updateUserInterestsRequest,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.updateUserInterests(
        accessToken: preferenceCubit.userToken.toString(),
        updateUserInterestsRequest: updateUserInterestsRequest,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(ProfileUpdateUserInterestsSuccess()),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Get Top Accounts API call
  Future<void> getTopAccounts() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());

      var result = await profileRepo.getTopAccounts(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => emit(ProfileTopAccountsSuccess(response: response)),
      );
    } else {
      return emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

// Follow User API call
  Future<bool> followUser({required int userId}) async {
    bool isDone = false;
    if (await networkConnectionChecker.isConnected) {
      var result = await profileRepo.followUser(
        accessToken: preferenceCubit.userToken.toString(),
        userId: userId,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => isDone = true,
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
    return isDone;
  }

// UnFollow User API call
  Future<bool> unFollowUser({required int userId}) async {
    bool isDone = false;

    if (await networkConnectionChecker.isConnected) {
      var result = await profileRepo.unFollowUser(
        accessToken: preferenceCubit.userToken.toString(),
        userId: userId,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (response) => isDone = true,
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
    return isDone;
  }

  // get blocked list
  Future<void> getBlockedList() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());
      final Either<Failure, GetBlockedListResponse> result =
          await profileRepo.getBlockedList(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (blockedListResponse) => emit(BlockedListIsLoadedSuccess(
            getBlockedListResponse: blockedListResponse)),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // get friends list
  Future<void> getFriendsList() async {
    if (await networkConnectionChecker.isConnected) {
      emit(ProfileLoading());
      final Either<Failure, GetFriendsListResponse> result =
          await profileRepo.getFriendsList(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (friendsListResponse) => emit(FriendsListLoadedSuccess(
            getFriendsListResponse: friendsListResponse)),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // add friend
  Future<void> addFriend({required int uid}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(AddFriendState());
      final Either<Failure, Unit> result = await profileRepo.sendFriendRequest(
        accessToken: preferenceCubit.userToken.toString(),
        userId: uid,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (right) => emit(AddFriendSuccessState()),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // unfriend user
  Future<void> unfriendUser({required int uid}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(UnfriendUserState());
      final Either<Failure, Unit> result = await profileRepo.unfriendUser(
        accessToken: preferenceCubit.userToken.toString(),
        userId: uid,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (right) => emit(UnfriendUserSuccessState()),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // block user
  Future<void> blockUser({required String uid}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(BlockingUserState());
      final Either<Failure, Unit> result = await profileRepo.blockUser(
        accessToken: preferenceCubit.userToken.toString(),
        id: uid,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (right) => emit(BlockedUserSaccessfulState()),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // unblock user
  Future<void> unblockUser({required String uid}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(UnBlockingUserState());
      final Either<Failure, Unit> result = await profileRepo.unblockUser(
        accessToken: preferenceCubit.userToken.toString(),
        id: uid,
      );
      result.fold(
        (failure) => emit(ProfileFailure(failure: failure)),
        (right) => emit(UnBlockedUserSaccessfulState()),
      );
    } else {
      emit(
        ProfileFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

//* For Profile Process Handler
  int currentPageIndex = 0;
  final PageController pageController = PageController(initialPage: 0);
  List<Widget> getSlides() => [
        const FillAccountProfile(),
        const ChooseInterestsProfile(),
        const FollowTopAccountsProfile(),
      ];

//* For Profile Image Handler
  File? _profileImageFile;
  File? get profileImageFile => _profileImageFile;
  void setProfileImage({
    File? profileImageFile,
  }) async {
    _profileImageFile = profileImageFile;
    emit(ProfileInitial());
  }

//* For Country Selection Handler
  Country? country;
  set setCountry(Country country) {
    this.country = country;
    emit(ProfileInitial());
  }

//* For Phone Number Handler
  PhoneNumber? _userPhoneNumber;
  bool isPhoneNumberVerified = false;
  PhoneNumber? get getUserPhoneNumber => _userPhoneNumber;
  void setUserPhoneNumber({required PhoneNumber number}) {
    _userPhoneNumber = number;
  }

  //* For OTP Handler
  bool isOtpExpired = false;
  void expireOtp() {
    // Update when calling api
    isOtpExpired = true;
    emit(ProfileInitial());
  }

  void resetOtp() {
    isOtpExpired = false;
  }

//* For Gender Selection Handler
  GenderGroupValue? genderGroupValue;
  String gender = '';
  void changeGender(
      {required GenderGroupValue selectedGenderGroupValue,
      required String genderValue}) {
    genderGroupValue = selectedGenderGroupValue;
    gender = genderValue;
    emit(ProfileInitial());
  }

//* For BirthDay Selection Handler
  List<DateTime?> date = [
    DateTime.now(),
  ];
  String? birthDate;
  onDateChanged() {
    birthDate = DateFormat('yyyy-MM-dd').format(date[0]!);
    debugPrint("Birthday :  $birthDate");
    emit(ProfileInitial());
  }

//* For Adding New Interest Handler
  String newInterest = '';
  void addingNewInterest() {
    // TODO : Add New Interest to your list then to your Backend
  }

//* For Adding or removing Interests from user interests list
  List<int> userInterestsIndexes = [];
  void addRemoveInterest(int interestIndex) {
    interestIndex = interestIndex + 1; // The received list order is one based
    if (!userInterestsIndexes.contains(interestIndex)) {
      userInterestsIndexes.add(interestIndex);
    } else {
      userInterestsIndexes.removeWhere(
        (element) => element == interestIndex,
      );
    }
  }

  void reSetProfileCubitData() {
    _profileImageFile = null;
    _userPhoneNumber = null;
    country = null;
    genderGroupValue = null;
    gender = "";
    birthDate = null;
    userInterestsIndexes = [];
    newInterest = '';
    isPhoneNumberVerified = false;
  }
}

ProfileCubit getProfileCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<ProfileCubit>(context, listen: listen);
