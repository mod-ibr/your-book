
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_all_comments/get_all_comments_reponse_model.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comment_replies/GetCommentRepliesModel.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comments_reactions/GetCommentsReactionsResponse.dart';

abstract class CommentsReactionsState {}

class InitialCommentsReactionsState extends CommentsReactionsState {}

class CommentsLoadingState extends CommentsReactionsState {}

class CommentsErrorState extends CommentsReactionsState {
  final Failure failure ;
  CommentsErrorState({required this.failure});
}

class CreatingCommentState extends CommentsReactionsState {}
class CommentCreatedSuccessfullyState extends CommentsReactionsState {}

class ReplyingCommentState extends CommentsReactionsState {}
class RepliedOnCommentSuccessfullyState extends CommentsReactionsState {}

class ReactingOnCommentState extends CommentsReactionsState {}
class ReactedOnCommentSuccessfullyState extends CommentsReactionsState {}

class DeletingCommentState extends CommentsReactionsState {}
class CommentDeletedSuccessfullyState extends CommentsReactionsState {}

class LoadingAllCommentsState extends CommentsReactionsState {}
class AllCommentsLoadedSuccessfullyState extends CommentsReactionsState {
  final GetAllCommentsResponseModel getAllCommentsResponseModel ;
  AllCommentsLoadedSuccessfullyState({required this.getAllCommentsResponseModel});
}

class LoadingCommentReactionsState extends CommentsReactionsState {}
class CommentReactionsLoadedSuccessfullyState extends CommentsReactionsState {
  final GetCommentsReactionsResponse getCommentsReactionsResponse ;
  CommentReactionsLoadedSuccessfullyState({required this.getCommentsReactionsResponse});
}

class LoadingCommentRepliesState extends CommentsReactionsState {}
class CommentRepliesLoadedSuccessfullyState extends CommentsReactionsState {
  final GetCommentRepliesModel getCommentRepliesModel ;
  CommentRepliesLoadedSuccessfullyState({required this.getCommentRepliesModel});
}