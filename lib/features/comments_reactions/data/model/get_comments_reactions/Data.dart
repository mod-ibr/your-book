

import 'package:yourbook/features/comments_reactions/data/model/get_comments_reactions/Like.dart';

class Data {
  Data({
      this.reactionModels,});

  Data.fromJson(dynamic json) {
    if (json['ReactionModel'] != null) {
      reactionModels = [];
      json['ReactionModel'].forEach((v) {
        reactionModels?.add(ReactionModel.fromJson(v));
      });
    }
  }
  List<ReactionModel>? reactionModels;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (reactionModels != null) {
      map['like'] = reactionModels?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}