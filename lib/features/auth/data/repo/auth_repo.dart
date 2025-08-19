import 'package:dartz/dartz.dart';
import 'package:yourbook/features/auth/data/model/request_login.dart';
import 'package:yourbook/features/auth/data/model/request_register.dart';
import 'package:yourbook/features/auth/data/model/response_login.dart';
import 'package:yourbook/features/auth/data/model/response_logout/response_logout.dart';
import 'package:yourbook/features/auth/data/model/response_register/response_register.dart';
import 'package:yourbook/features/auth/data/model/response_reset_pass.dart';
import '../../../../core/services/failures/failure.dart';
import '../model/request_reset_pass.dart';

abstract class AuthRepo {
  Future<Either<Failure, ResponseLogin>> loginUser(
      {required RequestLogin requestLoginData});
  Future<Either<Failure, ResponseRegister>> registerUser(
      {required RequestRegister requestRegisterData});
  Future<Either<Failure, ResponseResetPass>> resetPassword(
      {required RequestResetPass requestResetPassData});
  Future<Either<Failure, ResponseLogout>> logoutUser(
      {required String accessToken});
}
