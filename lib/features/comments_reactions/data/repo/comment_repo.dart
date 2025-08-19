
import 'package:dartz/dartz.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/comments_reactions/data/model/create_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_all_comments/get_all_comments_reponse_model.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comment_replies/GetCommentRepliesModel.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comments_reactions/GetCommentsReactionsResponse.dart';
import 'package:yourbook/features/comments_reactions/data/model/reply_comment_request.dart';

abstract class CommentsRepo {
  Future<Either<Failure,void>> createComment({required CreateCommentRequestModel createCommentRequestModel,required String accessToken,required String postId});
  Future<Either<Failure,void>> replyOnComment({required ReplyCommentRequestModel replyCommentRequestModel,required String accessToken,required String postId,required
  String commentId});
  Future<Either<Failure,void>> reactWithComment({required String reaction,required String accessToken,required String postId,required String
  commentId});
  Future<Either<Failure,void>> deleteComment({required String postId,required String commentId,required String accessToken});
  Future<Either<Failure,GetAllCommentsResponseModel>> getAllComments({required String postId,required String accessToken,String ?url});
  Future<Either<Failure,GetCommentsReactionsResponse>> getCommentReactions({required String postId,required String commentId,required String
  accessToken});

  Future<Either<Failure,GetCommentRepliesModel>> getCommentReplies({required String postId,required String commentId,required String accessToken,
    String ? url});

}