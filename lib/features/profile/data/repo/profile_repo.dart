import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:yourbook/features/profile/data/models/get_blocked_list_response.dart';
import 'package:yourbook/features/profile/data/models/get_friends_list_response/get_friends_list_response.dart';
import 'package:yourbook/features/profile/data/models/get_general_info_response/get_general_info_response.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_request.dart';

import '../../../../core/services/failures/failure.dart';
import '../models/get_interests_model_response/get_interests_model_response.dart';
import '../models/get_top_accounts_response/get_top_accounts_response.dart';
import '../models/update_general_info_response/update_general_info_response.dart';
import '../models/update_user_interests_request.dart';

abstract class ProfileRepo {
  Future<Either<Failure, Unit>> phoneNumberSignUp({
    required String completePhoneNumber,
    required void Function(FirebaseAuthException) verificationFailed,
    required void Function(String, int?) codeSent,
  });
  Future<Either<Failure, Unit>> submitOTP(
      {required String smsCode, required String verificationId});
  Future<Either<Failure, UpdateGeneralInfoResponse>> updateGeneralInfo({
    required String accessToken,
    required UpdateGeneralInfoRequest requestUpdateGeneralInfo,
  });

  Future<Either<Failure, GetGeneralInfoResponse>> getGeneralInfo({
    required String accessToken,
  });
  Future<Either<Failure, GetInterestsModelResponse>> getAllInterests({
    required String accessToken,
  });
  Future<Either<Failure, GetInterestsModelResponse>> getUserInterests({
    required String accessToken,
  });
  Future<Either<Failure, Unit>> sendEmailVerificationCode(
      {required String accessToken});

  Future<Either<Failure, Unit>> verifyEmailByOtp({
    required String accessToken,
    required String otpCode,
  });
  Future<Either<Failure, Unit>> updateUserInterests({
    required String accessToken,
    required UpdateUserInterestsRequest updateUserInterestsRequest,
  });

  Future<Either<Failure, GetTopAccountsResponse>> getTopAccounts({
    required String accessToken,
  });

  Future<Either<Failure, Unit>> followUser({
    required String accessToken,
    required int userId,
  });

  Future<Either<Failure, Unit>> unFollowUser({
    required String accessToken,
    required int userId,
  });

  Future<Either<Failure, GetFriendsListResponse>> getFriendsList(
      {required String accessToken});

  Future<Either<Failure, Unit>> sendFriendRequest({
    required String accessToken,
    required int userId,
  });

  Future<Either<Failure, Unit>> unfriendUser({
    required String accessToken,
    required int userId,
  });

  Future<Either<Failure, GetBlockedListResponse>> getBlockedList(
      {required String accessToken});

  Future<Either<Failure, Unit>> blockUser(
      {required String accessToken, required String id});
  Future<Either<Failure, Unit>> unblockUser(
      {required String accessToken, required String id});
}
