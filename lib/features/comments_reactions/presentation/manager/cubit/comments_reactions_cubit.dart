import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/network/network_connection_checker.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/comments_reactions/data/model/commetn_model.dart';
import 'package:yourbook/features/comments_reactions/data/model/create_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/model/reply_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/repo/comment_repo.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_state.dart';

enum ReactedType {post,comment,message}
enum EmojiValues {initial,like,love,happy,sad,angry,wow}
enum CommentMediaTypes {images,audios}

class CommentsReactionsCubit extends Cubit<CommentsReactionsState> {

  final NetworkConnectionChecker networkConnectionChecker;
  final CommentsRepo commentsRepo;
  final PreferencesCubit preferencesCubit;

  CommentsReactionsCubit({
    required this.networkConnectionChecker,
    required this.commentsRepo,
    required this.preferencesCubit,
  }) : super(InitialCommentsReactionsState());

  Future<void> createComment({required CreateCommentRequestModel createCommentRequestModel, required String postId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(CreatingCommentState());
      final result = await commentsRepo.createComment(
        createCommentRequestModel: createCommentRequestModel,
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
      );
      result.fold(
        (failure) => emit(CommentsErrorState(failure: failure)),
        (response) => emit(CommentCreatedSuccessfullyState()),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> replyComment({required ReplyCommentRequestModel replyCommentRequestModel, required String postId,required String commentId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ReplyingCommentState());
      final result = await commentsRepo.replyOnComment(
        replyCommentRequestModel: replyCommentRequestModel,
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
        commentId: commentId,
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (response) => emit(RepliedOnCommentSuccessfullyState()),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> reactComment({required String reaction, required String postId,required String commentId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ReactingOnCommentState());
      final result = await commentsRepo.reactWithComment(
        reaction: reaction,
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
        commentId: commentId,
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (response) => emit(ReactedOnCommentSuccessfullyState()),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> deleteComment({required String postId,required String commentId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(DeletingCommentState());
      final result = await commentsRepo.deleteComment(
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
        commentId: commentId,
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (response) => emit(CommentDeletedSuccessfullyState()),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<List<CommentModel>> getAllComments({required String postId,String ? url}) async {
    List<CommentModel> ? comments ;
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingAllCommentsState());
      final result = await commentsRepo.getAllComments(
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (getAllCommentsResponseModel) {
              comments = getAllCommentsResponseModel.data.comments;
              return emit(AllCommentsLoadedSuccessfullyState(getAllCommentsResponseModel: getAllCommentsResponseModel));
            },
      );
    } else {
      emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
    return comments??[];
  }

  Future<void> getCommentReactions({required String postId,required String commentId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingCommentReactionsState());
      final result = await commentsRepo.getCommentReactions(
        accessToken: preferencesCubit.userToken.toString(),
        postId: postId,
        commentId: commentId
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (getCommentsReactionsResponse) => emit(CommentReactionsLoadedSuccessfullyState(getCommentsReactionsResponse: getCommentsReactionsResponse)),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> getCommentReplies({required String postId,required String commentId,String ? url}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingCommentRepliesState());
      final result = await commentsRepo.getCommentReplies(
          accessToken: preferencesCubit.userToken.toString(),
          postId: postId,
          commentId: commentId
      );
      result.fold(
            (failure) => emit(CommentsErrorState(failure: failure)),
            (getCommentRepliesModel) => emit(CommentRepliesLoadedSuccessfullyState(getCommentRepliesModel: getCommentRepliesModel)),
      );
    } else {
      return emit(
        CommentsErrorState(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }
}

CommentsReactionsCubit getCommentsReactionsCubit (BuildContext context,{bool listen = false})
=> BlocProvider.of<CommentsReactionsCubit>(context,listen: listen);

