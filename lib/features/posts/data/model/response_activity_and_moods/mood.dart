class Mood {
  int? id;
  String? mood;
  String? moodPicSvg;

  Mood({this.id, this.mood, this.moodPicSvg});

  @override
  String toString() => 'Mood(id: $id, mood: $mood, moodPic: $moodPicSvg)';

  factory Mood.fromJson(Map<String, dynamic> json) => Mood(
        id: json['id'] as int?,
        mood: json['mood'] as String?,
        moodPicSvg: json['mood_pic'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'mood': mood,
        'mood_pic': moodPicSvg,
      };
}
