import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/features/posts/data/model/get_my_posts_response/GetMyPostsResponseModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/GetPostReactionModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/GetPostResponseModel.dart';
import 'package:yourbook/features/posts/data/model/request_create_post/request_create_post.dart';
import 'package:yourbook/features/posts/data/model/response_activity_and_moods/response_activity_and_moods.dart';
import 'package:yourbook/features/posts/data/model/response_create_post/response_create_post.dart';
import 'package:yourbook/features/posts/data/repo/posts_repo.dart';
import '../../../../core/services/failures/failure.dart';
import '../../../../core/services/failures/server_failure_dio.dart';

class PostsRepoImpl implements PostsRepo {
  final DioApiServices dioApiServices;

  PostsRepoImpl({
    required this.dioApiServices,
  });

  @override
  Future<Either<Failure, ResponseActivityAndMoods>> getActivityAndMoods({
    required String accessToken,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });

      var response = await dioApiServices.get(
        endPoint: "/api/v1/moods",
        options: options,
      );
      return Right(ResponseActivityAndMoods.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, ResponseCreatePost>> createPost({
    required String accessToken,
    required RequestCreatePost requestCreatePost,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });

      // Create FormData object for multipart request
      FormData? formData;

      // Add other fields to the FormData object
      formData = FormData.fromMap(requestCreatePost.toJson());

      // Add images and videos to the FormData object
      if (requestCreatePost.images != null &&
          requestCreatePost.images!.isNotEmpty) {
        for (File image in requestCreatePost.images!) {
          formData.files.add(MapEntry(
            'images[]',
            await MultipartFile.fromFile(image.path),

            // MultipartFile.fromFileSync(image.path),
          ));
        }
      }

      if (requestCreatePost.videos != null &&
          requestCreatePost.videos!.isNotEmpty) {
        for (File video in requestCreatePost.videos!) {
          formData.files.add(MapEntry(
            'videos[]',
            await MultipartFile.fromFile(video.path),

            // MultipartFile.fromFileSync(video.path),
          ));
        }
      }
      if (requestCreatePost.audios != null) {
        formData.files.add(MapEntry(
          'audios[]',
          await MultipartFile.fromFile(requestCreatePost.audios!.path),

          // MultipartFile.fromFileSync(audio.path),
        ));
      }

      var response = await dioApiServices.post(
        endPoint: "/api/v1/posts",
        data: formData,
        options: options,
      );
      return Right(
        ResponseCreatePost.fromJson(response),
      );
    } catch (e) {
      return Left(_handleError(e));
    }
  }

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
  Future<Either<Failure, GetPostResponseModel>> getPost(
      {required String postId, required String token}) async {
    try {
      var response = await dioApiServices.get(
          endPoint: "/api/v1/posts/$postId",
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ));
      return Right(GetPostResponseModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetMyPostsResponseModel>> getMyPosts(
      {required String token, String? url}) async {
    try {
      var response = await dioApiServices.get(
          endPoint: url ?? "/api/v1/posts",
          ignoreBaseUrl: url != null,
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ));
      return Right(GetMyPostsResponseModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> reactToPost(
      {required String reaction,
      required String postId,
      required String token}) async {
    try {
      await dioApiServices.post(
          endPoint: "/api/v1/posts/$postId/react",
          data: {"reaction": reaction},
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ));
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetPostReactionModel>> getPostReaction({
    required String postId,
    required String token,
  }) async {
    try {
      final response = await dioApiServices.get(
          endPoint: "/api/v1/posts/$postId/reactions",
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ));
      return Right(GetPostReactionModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }
}
