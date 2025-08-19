import 'package:dartz/dartz.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/home/data/models/get_friend_request_response/get_friend_request_response.dart';

abstract class HomeRepo {
  Future<Either<Failure, GetFriendRequestResponse>> getFriendRequestResponse({
    required String accessToken,
    String? endPoint,
  });
  Future<Either<Failure, Unit>> sendFriendRequest({
    required String accessToken,
    required String id,
  });
  Future<Either<Failure, Unit>> acceptFriendRequest({
    required String accessToken,
    required String id,
  });
  Future<Either<Failure, Unit>> denyFriendRequest({
    required String accessToken,
    required String id,
  });
}
