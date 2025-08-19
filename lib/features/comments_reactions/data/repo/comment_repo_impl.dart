
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/core/services/failures/server_failure_dio.dart';
import 'package:yourbook/features/comments_reactions/data/model/create_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_all_comments/get_all_comments_reponse_model.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comment_replies/GetCommentRepliesModel.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_comments_reactions/GetCommentsReactionsResponse.dart';
import 'package:yourbook/features/comments_reactions/data/model/reply_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/repo/comment_repo.dart';

class CommentsRepoImpl extends CommentsRepo {
  DioApiServices dioApiServices;

  CommentsRepoImpl({required this.dioApiServices});

  Failure _handleError(Object e) {
    if (e is DioException) {
      return ServerFailureDio.handleNetworkErrorType(e);
    }
    return ServerFailureDio(
      exceptionType: DioExceptionType.unknown,
      expMsgCode: NetworkExpMsgCodes.unKnowingExpCode,
      errorMessage: e.toString(),
    );
  }

  @override
  Future<Either<Failure, void>> createComment({required CreateCommentRequestModel createCommentRequestModel, required String accessToken, required String postId}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      FormData formData = FormData.fromMap(createCommentRequestModel.toJson());
      if (createCommentRequestModel.images.isNotEmpty) {
        for (var item in createCommentRequestModel.images) {
          formData.files.add(
            MapEntry(
              "images[]",
              MultipartFile.fromFileSync(item.path,filename: item.path.split('/').last),
            ),
          );
        }
      }
      if ( createCommentRequestModel.audios.isNotEmpty) {
        for (var item in createCommentRequestModel.audios) {
          formData.files.add(
            MapEntry(
              "audios",
              MultipartFile.fromFileSync(item.path,filename: item.path.split('/').last),
            ),
          );
        }
      }
      await dioApiServices.post(
        endPoint: "/api/v1/posts/$postId/comments",
        options: options,
        data: formData,
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> replyOnComment({
    required ReplyCommentRequestModel replyCommentRequestModel,
    required String accessToken,
    required String postId,
    required String commentId,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      FormData formData = FormData.fromMap(replyCommentRequestModel.toJson());
      if (replyCommentRequestModel.images.isNotEmpty) {
        for (var item in replyCommentRequestModel.images) {
          formData.files.add(
            MapEntry(
              "images[]",
              MultipartFile.fromFileSync(item.path,filename: item.path.split('/').last),
            ),
          );
        }
      }
      if ( replyCommentRequestModel.audios.isNotEmpty) {
        for (var item in replyCommentRequestModel.audios) {
          formData.files.add(
            MapEntry(
              "audios",
              MultipartFile.fromFileSync(item.path,filename: item.path.split('/').last),
            ),
          );
        }
      }
      await dioApiServices.post(
        endPoint: "/api/v1/posts/$postId/comments/$commentId/reply",
        options: options,
        data: formData,
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> reactWithComment({
    required String reaction,
    required String accessToken,
    required String postId,
    required String commentId,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      await dioApiServices.post(
        endPoint: "/api/v1/posts/$postId/comments/$commentId/react",
        options: options,
        data: {
          "reaction": reaction,
        },
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteComment({
    required String accessToken,
    required String postId,
    required String commentId,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      await dioApiServices.delete(
        endPoint: "/api/v1/posts/$postId/comments/$commentId/delete",
        options: options,
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetAllCommentsResponseModel>> getAllComments({
    required String postId,
    required String accessToken,
    String ? url,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: url ?? "/api/v1/posts/$postId/comments",
        options: options,
        ignoreBaseUrl: url != null,
      );
      return Right(GetAllCommentsResponseModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetCommentsReactionsResponse>> getCommentReactions({
    required String postId,
    required String commentId,
    required String accessToken,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: "/api/v1/posts/$postId/comments/$commentId/react",
        options: options,
      );
      return Right(GetCommentsReactionsResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }


  @override
  Future<Either<Failure, GetCommentRepliesModel>> getCommentReplies({required String postId, required String commentId, required String
  accessToken,String ? url}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: url ?? "/api/v1/posts/$postId/comments/$commentId",
        options: options,
        ignoreBaseUrl: url != null,
      );
      return  Right(GetCommentRepliesModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }
}
