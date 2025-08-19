part of 'auth_cubit.dart';

sealed class AuthState {}

//* Common States
final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthFailure extends AuthState {
  final Failure? failure;
  AuthFailure({
    this.failure,
  });
}

//* LogIn states
final class AuthLoggedIn extends AuthState {
  final String accessToken;

  AuthLoggedIn(this.accessToken);
}

//* Logout states
final class AuthLoggedOut extends AuthState {
  final ResponseLogout response;
  AuthLoggedOut({required this.response});
}

//* Registration states
final class AuthRegistered extends AuthState {
  final ResponseRegister response;

  AuthRegistered({required this.response});
}

//* Password-Reset states
final class AuthResetPasswordSuccess extends AuthState {}

//* UI states
final class AuthForgetPassSuccess extends AuthState {}

final class AuthForgetPassFailure extends AuthState {}
