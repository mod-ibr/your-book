class Mood {
  int? id;
  String? activity;
  String? activityPic;
  String? mood;
  String? moodPic;

  Mood({this.id, this.activity, this.activityPic, this.mood, this.moodPic});

  @override
  String toString() {
    return 'Mood(id: $id, activity: $activity, activityPic: $activityPic, mood: $mood, moodPic: $moodPic)';
  }

  factory Mood.fromJson(Map<String, dynamic> json) => Mood(
        id: json['id'] as int?,
        activity: json['activity'] as String?,
        activityPic: json['activity_pic'] as String?,
        mood: json['mood'] as String?,
        moodPic: json['mood_pic'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'activity': activity,
        'activity_pic': activityPic,
        'mood': mood,
        'mood_pic': moodPic,
      };
}
