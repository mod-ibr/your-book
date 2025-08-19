class UpdateUserInterestsRequest {
  List<int>? interests;

  UpdateUserInterestsRequest({this.interests});

  factory UpdateUserInterestsRequest.fromJson(Map<String, dynamic> json) {
    return UpdateUserInterestsRequest(
      interests: json['interests'] as List<int>?,
    );
  }

  Map<String, dynamic> toJson() => {
        'interests': interests,
      };
}
