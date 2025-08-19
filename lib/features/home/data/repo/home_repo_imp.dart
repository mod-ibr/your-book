import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/core/services/failures/server_failure_dio.dart';
import 'package:yourbook/features/home/data/models/get_friend_request_response/get_friend_request_response.dart';
import 'package:yourbook/features/home/data/repo/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final DioApiServices dioApiServices;

  HomeRepoImpl({required this.dioApiServices});

  @override
  Future<Either<Failure, GetFriendRequestResponse>> getFriendRequestResponse(
      {required String accessToken, String? endPoint}) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      final response = await dioApiServices.get(
        endPoint: endPoint ?? "/api/v1/friendship/friend-requests",
        options: options,
        ignoreBaseUrl: endPoint != null,
      );
      return Right(GetFriendRequestResponse.fromJson(response));
    } catch (e) {
      debugPrint("Error path : home repo / getFriendRequestResponse() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendFriendRequest({
    required String id,
    required String accessToken,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/friend-request/$id/send",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      debugPrint("Error path : home repo / sendFriendRequest() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> acceptFriendRequest({
    required String id,
    required String accessToken,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/friend-request/$id/accept",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      debugPrint("Error path : home repo / acceptFriendRequest() ");
      debugPrint(e.toString());
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> denyFriendRequest({
    required String id,
    required String accessToken,
  }) async {
    try {
      Options options = Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      );
      await dioApiServices.post(
        endPoint: "/api/v1/friendship/friend-request/$id/deny",
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      debugPrint("Error path : home repo / denyFriendRequest() ");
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
