part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

//* Common States
final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileFailure extends ProfileState {
  final Failure? failure;
  ProfileFailure({
    this.failure,
  });
}
//* Phone Auth Sign up

final class AuthPhoneNumberEntered extends ProfileState {}

final class AuthPhoneRegistered extends ProfileState {}

final class AuthOtpExpired extends ProfileState {}

//* For Email Verification code
final class AuthEmailVerified extends ProfileState {}

final class AuthEmailVerificationCodeSent extends ProfileState {}

//* Update General info state
final class ProfileUpdateGeneralInfoSuccess extends ProfileState {
  final UpdateGeneralInfoResponse response;

  ProfileUpdateGeneralInfoSuccess({required this.response});
}

//* Get General info state
final class ProfileGetGeneralInfoSuccess extends ProfileState {
  final GetGeneralInfoResponse response;
  ProfileGetGeneralInfoSuccess({required this.response});
}

final class ProfileGetGeneralInfoLoading extends ProfileState {}

//* Get All Interests and user Interests state
final class ProfileGetInterestsSuccess extends ProfileState {
  final GetInterestsModelResponse response;
  ProfileGetInterestsSuccess({required this.response});
}

//* Update User Interests state
final class ProfileUpdateUserInterestsSuccess extends ProfileState {
  ProfileUpdateUserInterestsSuccess();
}

//* Get Top accounts state
final class ProfileTopAccountsSuccess extends ProfileState {
  final GetTopAccountsResponse response;
  ProfileTopAccountsSuccess({required this.response});
}

// get blocked list
final class BlockedListIsLoadedSuccess extends ProfileState {
  final GetBlockedListResponse getBlockedListResponse;
  BlockedListIsLoadedSuccess({required this.getBlockedListResponse});
}

final class BlockingUserState extends ProfileState {}

final class BlockedUserSaccessfulState extends ProfileState {}

final class UnBlockingUserState extends ProfileState {}

final class UnBlockedUserSaccessfulState extends ProfileState {}

// get friend list
final class FriendsListLoadedSuccess extends ProfileState {
  final GetFriendsListResponse getFriendsListResponse;
  FriendsListLoadedSuccess({required this.getFriendsListResponse});
}

final class AddFriendState extends ProfileState {}

final class AddFriendSuccessState extends ProfileState {}

final class UnfriendUserState extends ProfileState {}

final class UnfriendUserSuccessState extends ProfileState {}
