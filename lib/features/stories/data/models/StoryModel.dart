import 'package:yourbook/features/comments_reactions/data/model/MediaModel.dart';

import 'Views.dart';
import 'Author.dart';

class StoryModel {
  StoryModel({
      this.id, 
      this.userId, 
      this.content, 
      this.contentBackground, 
      this.privacy, 
      this.createdAt, 
      this.media, 
      this.views, 
      this.viewedAt, 
      this.author, 
      this.reactionSummary, 
      this.myReactions,});

  StoryModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    content = json['content'];
    contentBackground = json['content_background'];
    privacy = json['privacy'];
    createdAt = json['created_at'];
    if (json['media'] != null) {
      media = [];
      json['media'].forEach((v) {
        media?.add(MediaModel.fromJson(v));
      });
    }
    if (json['views'] != null) {
      views = [];
      json['views'].forEach((v) {
        views?.add(Views.fromJson(v));
      });
    }
    viewedAt = json['viewed_at'];
    author = json['author'] != null ? Author.fromJson(json['author']) : null;
    if (json['reaction_summary'] != null) {
      reactionSummary = [];
      json['reaction_summary'].forEach((v) {
        reactionSummary?.add(v);
      });
    }
    if (json['my_reactions'] != null) {
      myReactions = [];
      json['my_reactions'].forEach((v) {
        myReactions?.add(v);
      });
    }
  }
  int? id;
  int? userId;
  String? content;
  String? contentBackground;
  String? privacy;
  String? createdAt;
  List<MediaModel>? media;
  List<Views>? views;
  String? viewedAt;
  Author? author;
  List<Map<String,dynamic>>? reactionSummary;
  List<Map<String,dynamic>>? myReactions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['content'] = content;
    map['content_background'] = contentBackground;
    map['privacy'] = privacy;
    map['created_at'] = createdAt;
    if (media != null) {
      map['media'] = media?.map((v) => v.toJson()).toList();
    }
    if (views != null) {
      map['views'] = views?.map((v) => v.toJson()).toList();
    }
    map['viewed_at'] = viewedAt;
    if (author != null) {
      map['author'] = author?.toJson();
    }
    if (reactionSummary != null) {
      map['reaction_summary'] = reactionSummary?.map((v) => v).toList();
    }
    if (myReactions != null) {
      map['my_reactions'] = myReactions?.map((v) => v).toList();
    }
    return map;
  }

}