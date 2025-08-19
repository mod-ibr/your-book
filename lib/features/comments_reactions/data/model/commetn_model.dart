

import 'package:yourbook/features/comments_reactions/data/model/MediaModel.dart';
import 'package:yourbook/features/comments_reactions/data/model/commenter.dart';
import 'package:yourbook/features/comments_reactions/data/model/reaction_summery.dart';

class CommentModel {
  CommentModel({
    this.children,
    required this.createdAt,
    required this.comment,
    required this.id,
    required this.reactionSummary,
    required this.commenter,
    required this.media,
  });

  List<CommentModel>? children;
  DateTime createdAt;
  String comment;
  int id;
  List<ReactionSummary> reactionSummary;
  Commenter commenter;
  List<MediaModel> media ;

  factory CommentModel.fromJson(Map<dynamic, dynamic> json) => CommentModel(
    children: json["children"] == null ? [] : List<CommentModel>.from(json["children"]!.map((x) => CommentModel.fromJson(x))),
    media: List<MediaModel>.from(json["media"]!.map((x) => MediaModel.fromJson(x))),
    createdAt: DateTime.parse(json["created_at"]),
    comment: json["comment"],
    id: json["id"],
    reactionSummary: List<ReactionSummary>.from(json["reaction_summary"].map((x) => ReactionSummary.fromJson(x))),
    commenter: Commenter.fromJson(json["commenter"]),
  );

  Map<dynamic, dynamic> toJson() => {
    "children": children == null ? [] : List<dynamic>.from(children!.map((x) => x.toJson())),
    "media": List<MediaModel>.from(media.map((x) => x.toJson())),
    "created_at": createdAt.toIso8601String(),
    "comment": comment,
    "id": id,
    "reaction_summary": List<dynamic>.from(reactionSummary.map((x) => x.toJson())),
    "commenter": commenter.toJson(),
  };
}