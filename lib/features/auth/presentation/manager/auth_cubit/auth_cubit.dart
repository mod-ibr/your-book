import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/auth/data/model/request_login.dart';
import 'package:yourbook/features/auth/data/model/request_register.dart';
import 'package:yourbook/features/auth/data/model/request_reset_pass.dart';
import 'package:yourbook/features/auth/data/model/response_logout/response_logout.dart';
import 'package:yourbook/features/auth/data/model/response_register/response_register.dart';
import 'package:yourbook/features/auth/data/repo/auth_repo.dart';
import '../../../../../core/network/network_connection_checker.dart';
part 'auth_state.dart';

enum ResetMethodGroupValue {
  email,
  phone,
}

enum NewPasswordState {
  success,
  failure,
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  final PreferencesCubit preferencesServices;
  final NetworkConnectionChecker networkConnectionChecker;

  AuthCubit({
    required this.authRepo,
    required this.preferencesServices,
    required this.networkConnectionChecker,
  }) : super(AuthInitial());

  //* For API calls

  // LogIn API call
  Future<void> loginUser({required RequestLogin requestLoginData}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(AuthLoading());

      var result = await authRepo.loginUser(requestLoginData: requestLoginData);
      result.fold(
        (failure) => emit(AuthFailure(failure: failure)),
        (responseUserData) async {
          await preferencesServices
              .saveUserToken(responseUserData.accessToken.toString());

          emit(AuthLoggedIn(responseUserData.accessToken.toString()));
        },
      );
    } else {
      return emit(
        AuthFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Register API call
  Future<void> registerUser(
      {required RequestRegister requestRegisterData}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(AuthLoading());

      var result = await authRepo.registerUser(
        requestRegisterData: requestRegisterData,
      );
      result.fold(
        (failure) => emit(AuthFailure(failure: failure)),
        (responseRegisterData) =>
            emit(AuthRegistered(response: responseRegisterData)),
      );
    } else {
      return emit(
        AuthFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // LogOut API call
  Future<void> logoutUser() async {
    await preferencesServices.removeUserToken();

    if (await networkConnectionChecker.isConnected) {
      emit(AuthLoading());

      var result = await authRepo.logoutUser(
          accessToken: preferencesServices.userToken.toString());
      result.fold(
        (failure) => emit(AuthFailure(failure: failure)),
        (responseLogoutData) async {
          emit(AuthLoggedOut(response: responseLogoutData));
        },
      );
    } else {
      return emit(
        AuthFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  // Reset Password using Email API call
  Future<void> resetPasswordUsingEmail({required String email}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(AuthLoading());

      var result = await authRepo.resetPassword(
          requestResetPassData: RequestResetPass(email: email));
      result.fold(
        (failure) => emit(AuthFailure(failure: failure)),
        (responseUserData) async {
          emit(AuthResetPasswordSuccess());
        },
      );
    } else {
      return emit(
        AuthFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  //* For New password state Handler
  void changeNewPassState(NewPasswordState state) {
    if (state == NewPasswordState.success) {
      emit(AuthForgetPassSuccess());
    } else {
      emit(AuthForgetPassFailure());
    }
  }

  ResetMethodGroupValue resetMethodGroupValue = ResetMethodGroupValue.email;

  void changeVerificationMethod(ResetMethodGroupValue value) {
    resetMethodGroupValue = value;
    emit(AuthInitial());
  }
}

AuthCubit getAuthCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<AuthCubit>(context, listen: listen);
