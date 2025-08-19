
import 'package:yourbook/features/stories/data/models/StoryModel.dart';

class UserStoryData {
  UserStoryData({
      this.id, 
      this.name, 
      this.username, 
      this.email, 
      this.phone, 
      this.privacy, 
      this.avatar, 
      this.storiesCount, 
      this.storiesViewed, 
      this.stories,});

  UserStoryData.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    phone = json['phone'];
    privacy = json['privacy'];
    avatar = json['avatar'];
    storiesCount = json['stories_count'];
    storiesViewed = json['stories_viewed'];
    if (json['stories'] != null) {
      stories = [];
      json['stories'].forEach((v) {
        stories?.add(StoryModel.fromJson(v));
      });
    }
  }
  int? id;
  String? name;
  dynamic username;
  String? email;
  String? phone;
  String? privacy;
  String? avatar;
  int? storiesCount;
  int? storiesViewed;
  List<StoryModel>? stories;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['username'] = username;
    map['email'] = email;
    map['phone'] = phone;
    map['privacy'] = privacy;
    map['avatar'] = avatar;
    map['stories_count'] = storiesCount;
    map['stories_viewed'] = storiesViewed;
    if (stories != null) {
      map['stories'] = stories?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}