import 'package:flutter/material.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import '../../localization/l10n.dart';

String mapFailureToMessage(Failure? failure, BuildContext context) {
  final locale = getL10n(context);

  if (failure != null) {
    switch (failure.exceptionType) {
      case NetworkExpMsgCodes.noInternetConnectionExpCode:
        return locale.offlineFailureMessage;
      case FirebaseExceptions.invalidPhoneNumber:
        return locale.inValidPhoneNumberFailureMessage;
      case FirebaseExceptions.invalidVerificationCode:
        return locale.invalidVerificationCodeFailureMessage;

      case FirebaseExceptions.sessionExpired:
        return locale.otpSessionExpired;
      default:
        return (failure.errorMessage != null &&
                failure.errorMessage!.isNotEmpty)
            ? failure.errorMessage!
            : locale.unknownError;
    }
  }
  return locale.unknownError;
}
