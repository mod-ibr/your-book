import 'package:yourbook/core/constants/constants.dart';

class RequestLogin {
  String grantType;
  String clientId;
  String clientSecret;
  String? username;
  String? password;

  RequestLogin({
    this.grantType = "password",
    this.clientId = "2",
    this.clientSecret = kClientSecret,
    this.username,
    this.password,
  });

  factory RequestLogin.fromJson(Map<String, dynamic> json) => RequestLogin(
        grantType: json['grant_type'] as String,
        clientId: json['client_id'] as String,
        clientSecret: json['client_secret'] as String,
        username: json['username'] as String?,
        password: json['password'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'grant_type': grantType,
        'client_id': clientId,
        'client_secret': clientSecret,
        'username': username,
        'password': password,
      };
}
