import 'account.dart';

class GetTopAccountsResponse {
  bool? success;
  int? statusCode;
  List<Account>? accounts;
  String? message;
  dynamic errors;

  GetTopAccountsResponse({
    this.success,
    this.statusCode,
    this.accounts,
    this.message,
    this.errors,
  });

  factory GetTopAccountsResponse.fromJson(Map<String, dynamic> json) {
    return GetTopAccountsResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      accounts: (json['data'] as List<dynamic>?)
          ?.map((e) => Account.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': accounts?.map((e) => e.toJson()).toList(),
        'message': message,
        'errors': errors,
      };
}
