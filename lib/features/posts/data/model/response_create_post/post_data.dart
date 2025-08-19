import 'media.dart';
import 'mood.dart';
import 'tagged_book.dart';
import 'tagged_friend.dart';

class PostData {
  int? id;
  int? userId;
  String? content;
  String? location;
  String? shareLink;
  String? privacy;
  int? showInFeed;
  DateTime? createdAt;
  Mood? mood;
  List<TaggedFriend>? taggedFriends;
  List<TaggedBook>? taggedBooks;
  List<Media>? media;
  List<dynamic>? reactionSummary;

  PostData({
    this.id,
    this.userId,
    this.content,
    this.location,
    this.shareLink,
    this.privacy,
    this.showInFeed,
    this.createdAt,
    this.mood,
    this.taggedFriends,
    this.taggedBooks,
    this.media,
    this.reactionSummary,
  });

  @override
  String toString() {
    return 'Data(id: $id, userId: $userId, content: $content, location: $location, shareLink: $shareLink, privacy: $privacy, showInFeed: $showInFeed, createdAt: $createdAt, mood: $mood, taggedFriends: $taggedFriends, taggedBooks: $taggedBooks, media: $media, reactionSummary: $reactionSummary)';
  }

  factory PostData.fromJson(Map<String, dynamic> json) => PostData(
        id: json['id'] as int?,
        userId: json['user_id'] as int?,
        content: json['content'] as String?,
        location: json['location'] as String?,
        shareLink: json['share_link'] as String?,
        privacy: json['privacy'] as String?,
        showInFeed: json['show_in_feed'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        mood: json['mood'] == null
            ? null
            : Mood.fromJson(json['mood'] as Map<String, dynamic>),
        taggedFriends: (json['tagged_friends'] as List<dynamic>?)
            ?.map((e) => TaggedFriend.fromJson(e as Map<String, dynamic>))
            .toList(),
        taggedBooks: (json['tagged_books'] as List<dynamic>?)
            ?.map((e) => TaggedBook.fromJson(e as Map<String, dynamic>))
            .toList(),
        media: (json['media'] as List<dynamic>?)
            ?.map((e) => Media.fromJson(e as Map<String, dynamic>))
            .toList(),
        reactionSummary: json['reaction_summary'] as List<dynamic>?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'content': content,
        'location': location,
        'share_link': shareLink,
        'privacy': privacy,
        'show_in_feed': showInFeed,
        'created_at': createdAt?.toIso8601String(),
        'mood': mood?.toJson(),
        'tagged_friends': taggedFriends?.map((e) => e.toJson()).toList(),
        'tagged_books': taggedBooks?.map((e) => e.toJson()).toList(),
        'media': media?.map((e) => e.toJson()).toList(),
        'reaction_summary': reactionSummary,
      };
}
