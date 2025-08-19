class ResponseLogin {
  String tokenType;
  int? expiresIn;
  String? accessToken;
  String? refreshToken;

  ResponseLogin({
    this.tokenType = "Bearer",
    this.expiresIn,
    this.accessToken,
    this.refreshToken,
  });

  factory ResponseLogin.fromJson(Map<String, dynamic> json) => ResponseLogin(
        tokenType: json['token_type'] as String,
        expiresIn: json['expires_in'] as int?,
        accessToken: json['access_token'] as String?,
        refreshToken: json['refresh_token'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'token_type': tokenType,
        'expires_in': expiresIn,
        'access_token': accessToken,
        'refresh_token': refreshToken,
      };
}
