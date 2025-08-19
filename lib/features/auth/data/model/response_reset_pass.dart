class ResponseResetPass {
  String? message;

  ResponseResetPass({this.message});

  factory ResponseResetPass.fromJson(Map<String, dynamic> json) {
    return ResponseResetPass(
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
      };
}
