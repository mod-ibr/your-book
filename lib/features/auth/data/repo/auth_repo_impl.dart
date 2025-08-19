import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/features/auth/data/model/request_login.dart';
import 'package:yourbook/features/auth/data/model/request_register.dart';
import 'package:yourbook/features/auth/data/model/response_login.dart';
import 'package:yourbook/features/auth/data/model/response_logout/response_logout.dart';
import 'package:yourbook/features/auth/data/model/response_register/response_register.dart';
import 'package:yourbook/features/auth/data/model/response_reset_pass.dart';
import 'package:yourbook/features/auth/data/repo/auth_repo.dart';
import '../../../../core/services/failures/failure.dart';
import '../../../../core/services/failures/server_failure_dio.dart';
import '../model/request_reset_pass.dart';

class AuthRepoImpl implements AuthRepo {
  final DioApiServices dioApiServices;

  AuthRepoImpl({
    required this.dioApiServices,
  });

  @override
  Future<Either<Failure, ResponseLogin>> loginUser(
      {required RequestLogin requestLoginData}) async {
    try {
      var response = await dioApiServices.post(
        endPoint: "/oauth/token",
        data: requestLoginData.toJson(),
      );
      return Right(
        ResponseLogin.fromJson(response),
      );
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ResponseRegister>> registerUser(
      {required RequestRegister requestRegisterData}) async {
    try {
      var response = await dioApiServices.post(
        endPoint: "/api/v1/user/register",
        data: requestRegisterData.toJson(),
      );
      return Right(
        ResponseRegister.fromJson(response),
      );
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ResponseLogout>> logoutUser(
      {required String accessToken}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      var response = await dioApiServices.post(
        endPoint: "/api/v1/user/logout",
        options: options,
      );
      return Right(
        ResponseLogout.fromJson(response),
      );
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ResponseResetPass>> resetPassword(
      {required RequestResetPass requestResetPassData}) async {
    try {
      var response = await dioApiServices.post(
        endPoint: "/api/v1/user/send-reset-link",
        data: requestResetPassData.toJson(),
      );
      return Right(ResponseResetPass.fromJson(response));
    } catch (e) {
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
