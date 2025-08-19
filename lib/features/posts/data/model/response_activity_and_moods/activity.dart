import 'mood.dart';

class Activity {
  String? activity;
  String? activityPicSvg;
  String? activityDescription;
  List<Mood>? moods;

  Activity({
    this.activity,
    this.activityPicSvg,
    this.activityDescription,
    this.moods,
  });

  @override
  String toString() {
    return 'Datum(activity: $activity, activityPic: $activityPicSvg, activityDescription: $activityDescription, moods: $moods)';
  }

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
        activity: json['activity'] as String?,
        activityPicSvg: json['activity_pic'] as String?,
        activityDescription: json['activity_description'] as String?,
        moods: (json['moods'] as List<dynamic>?)
            ?.map((e) => Mood.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'activity': activity,
        'activity_pic': activityPicSvg,
        'activity_description': activityDescription,
        'moods': moods?.map((e) => e.toJson()).toList(),
      };
}
