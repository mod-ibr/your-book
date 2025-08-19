class RequestResetPass {
  String email;

  RequestResetPass({required this.email});

  factory RequestResetPass.fromJson(Map<String, dynamic> json) {
    return RequestResetPass(
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() => {
        'email': email,
      };
}
