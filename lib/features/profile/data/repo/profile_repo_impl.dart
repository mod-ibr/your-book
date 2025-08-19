import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/features/profile/data/models/get_blocked_list_response.dart';
import 'package:yourbook/features/profile/data/models/get_friends_list_response/get_friends_list_response.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_request.dart';
import 'package:yourbook/features/profile/data/models/update_general_info_response/update_general_info_response.dart';
import 'package:yourbook/features/profile/data/models/update_user_interests_request.dart';
import 'package:yourbook/features/profile/data/repo/profile_repo.dart';

import '../../../../core/services/failures/failure.dart';
import '../../../../core/services/failures/server_failure_dio.dart';
import '../models/get_general_info_response/get_general_info_response.dart';
import '../models/get_interests_model_response/get_interests_model_response.dart';
import '../models/get_top_accounts_response/get_top_accounts_response.dart';

class ProfileRepoImpl implements ProfileRepo {
  final DioApiServices dioApiServices;
  ProfileRepoImpl({required this.dioApiServices});

  @override
  Future<Either<Failure, UpdateGeneralInfoResponse>> updateGeneralInfo({
    required String accessToken,
    required UpdateGeneralInfoRequest requestUpdateGeneralInfo,
  }) async {
    try {
      FormData? body;
      Map<String, dynamic> otherFields = requestUpdateGeneralInfo.toJson();
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      if (requestUpdateGeneralInfo.profileImage != null) {
        String fileName =
            requestUpdateGeneralInfo.profileImage!.path.split('/').last;

        // Create a Map for other fields
        Map<String, dynamic> data = {
          'photo': await MultipartFile.fromFile(
            requestUpdateGeneralInfo.profileImage!.path,
            filename: fileName,
          ),
          ...otherFields,
        };
        body = FormData.fromMap(data);
      }

      final response = await dioApiServices.post(
        endPoint: "/api/v1/user/update-general-info",
        data: body ?? otherFields,
        options: options,
      );

      return Right(UpdateGeneralInfoResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetGeneralInfoResponse>> getGeneralInfo(
      {required String accessToken}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: "/api/v1/user/general-info",
        options: options,
      );

      return Right(GetGeneralInfoResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetInterestsModelResponse>> getUserInterests(
      {required String accessToken}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: "/api/v1/user/get-interests",
        options: options,
      );

      return Right(GetInterestsModelResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetInterestsModelResponse>> getAllInterests(
      {required String accessToken}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: "/api/v1/utilities/get-interests",
        options: options,
      );

      return Right(GetInterestsModelResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetTopAccountsResponse>> getTopAccounts(
      {required String accessToken}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: "/api/v1/user/get-top-accounts",
        options: options,
      );

      return Right(GetTopAccountsResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> followUser({
    required String accessToken,
    required int userId,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/interactions/follow/$userId",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> unFollowUser({
    required String accessToken,
    required int userId,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/interactions/unfollow/$userId",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendFriendRequest({
    required String accessToken,
    required int userId,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/friend-request/$userId/send",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> unfriendUser({
    required String accessToken,
    required int userId,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/$userId/unfriend",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateUserInterests(
      {required String accessToken,
      required UpdateUserInterestsRequest updateUserInterestsRequest}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/user/update-interests",
        data: updateUserInterestsRequest.toJson(),
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetFriendsListResponse>> getFriendsList(
      {required String accessToken}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/friendship/friends",
        options: options,
      );
      return Right(GetFriendsListResponse.fromJson(response));
    } catch (e) {
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendEmailVerificationCode(
      {required String accessToken}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/email/verification-send-OTP",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyEmailByOtp(
      {required String accessToken, required String otpCode}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/email/verify",
        data: {"code": otpCode},
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

// Phone Number verification
  @override
  Future<Either<Failure, Unit>> phoneNumberSignUp(
      {required String completePhoneNumber,
      required void Function(FirebaseAuthException) verificationFailed,
      required void Function(String, int?) codeSent}) async {
    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: completePhoneNumber,
        timeout: const Duration(seconds: 60),
        verificationCompleted: (phoneAuthCredential) =>
            log('Phone Number verified'),
        verificationFailed: verificationFailed,
        codeSent: codeSent,
        codeAutoRetrievalTimeout: (verificationId) =>
            log('code Auto Retrieval Timeout,verificationId : $verificationId'),
      );

      return const Right(unit);
    } catch (e) {
      return const Left(
        Failure(
          exceptionType: FirebaseExceptions.unknowingExpCode,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, Unit>> submitOTP(
      {required String smsCode, required String verificationId}) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationId, smsCode: smsCode);
      log("credential : ${credential.signInMethod}");
      await FirebaseAuth.instance.signInWithCredential(credential);
      return const Right(unit);
    } catch (e) {
      log("ERROR in updateUserData: ${e.toString()}");
      if (e is FirebaseAuthException) {
        // Handle FirebaseAuthException
        switch (e.code) {
          case 'invalid-verification-code':
            return const Left(Failure(
              exceptionType: FirebaseExceptions.invalidVerificationCode,
            ));
          case 'invalid-verification-id':
            return const Left(Failure(
              exceptionType: FirebaseExceptions.invalidVerificationId,
            ));
          case 'session-expired':
            return const Left(Failure(
              exceptionType: FirebaseExceptions.sessionExpired,
            ));
          // Add more cases as needed for other FirebaseAuthException codes.
          default:
            return const Left(Failure(
              exceptionType: FirebaseExceptions.unknowingExpCode,
            ));
        }
      }
      return const Left(
        Failure(
          exceptionType: FirebaseExceptions.unknowingExpCode,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, GetBlockedListResponse>> getBlockedList(
      {required String accessToken}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: "/api/v1/friendship/blocked",
        options: options,
      );
      return Right(GetBlockedListResponse.fromJson(response));
    } catch (e) {
      debugPrint("Error path : profile cubit / getBlockedList() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> blockUser(
      {required String accessToken, required String id}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/$id/block",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      debugPrint("Error path : profile cubit / blockUser() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> unblockUser(
      {required String accessToken, required String id}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/$id/unblock",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      debugPrint("Error path : profile cubit / unblockUser() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  Failure _handleError(Object e) {
    if (e is DioException) {
      return ServerFailureDio.handleNetworkErrorType(e);
    }
    return ServerFailureDio(
      exceptionType: DioExceptionType.unknown,
      expMsgCode: NetworkExpMsgCodes.unKnowingExpCode,
      errorMessage: e.toString(),
    );
  }
}
