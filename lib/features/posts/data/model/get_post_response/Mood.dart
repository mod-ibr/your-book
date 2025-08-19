class Mood {
  Mood({
      this.id, 
      this.activity, 
      this.activityPic, 
      this.mood, 
      this.moodPic,});

  Mood.fromJson(dynamic json) {
    id = json['id'];
    activity = json['activity'];
    activityPic = json['activity_pic'];
    mood = json['mood'];
    moodPic = json['mood_pic'];
  }
  int? id;
  String? activity;
  String? activityPic;
  String? mood;
  String? moodPic;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['activity'] = activity;
    map['activity_pic'] = activityPic;
    map['mood'] = mood;
    map['mood_pic'] = moodPic;
    return map;
  }

}