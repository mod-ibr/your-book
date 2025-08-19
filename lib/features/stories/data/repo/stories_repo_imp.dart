import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/core/services/failures/server_failure_dio.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/data/models/get_stories/GetStoriesResponseModel.dart';
import 'package:yourbook/features/stories/data/models/get_stories_feed/GetStoriesFeed.dart';
import 'package:yourbook/features/stories/data/repo/stories_repo.dart';

class StoriesRepoImpl extends StoriesRepo {
  final DioApiServices dioApiServices;

  StoriesRepoImpl({required this.dioApiServices});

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
  Future<Either<Failure, Unit>> createStory({
    required CreateStoryRequestModel createStoryRequestModel,
    required String accessToken,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      FormData formData = FormData.fromMap(createStoryRequestModel.toJson());

      // Add images and videos to the FormData object
      if (createStoryRequestModel.images != null &&
          createStoryRequestModel.images!.isNotEmpty) {
        for (File image in createStoryRequestModel.images!) {
          formData.files.add(MapEntry(
            'images[]',
            await MultipartFile.fromFile(image.path),

            // MultipartFile.fromFileSync(image.path),
          ));
        }
      }

      if (createStoryRequestModel.videos != null &&
          createStoryRequestModel.videos!.isNotEmpty) {
        for (File video in createStoryRequestModel.videos!) {
          formData.files.add(MapEntry(
            'videos[]',
            await MultipartFile.fromFile(video.path),

            // MultipartFile.fromFileSync(video.path),
          ));
        }
      }
      if (createStoryRequestModel.audios != null &&
          createStoryRequestModel.audios!.isNotEmpty) {
        for (File audio in createStoryRequestModel.audios!) {
          formData.files.add(
            MapEntry(
              'audios[]',
              await MultipartFile.fromFile(audio.path),
            ),
          );
        }
      }

      await dioApiServices.post(
        endPoint: "/api/v1/stories",
        data: formData,
        options: options,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> markStoryAsViewed({
    required String storyId,
    required String accessToken,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      await dioApiServices.post(
        endPoint: "/api/v1/stories/$storyId/mark-viewed",
        options: options,
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteStory({
    required String storyId,
    required String accessToken,
  }) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      await dioApiServices.delete(
        endPoint: "/api/v1/stories/$storyId",
        options: options,
      );
      return const Right(null);
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetStoriesResponseModel>> getMyStories(
      {required String accessToken, String? url}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: url ?? "/api/v1/stories",
        options: options,
        ignoreBaseUrl: url != null,
      );
      return Right(GetStoriesResponseModel.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }

  @override
  Future<Either<Failure, GetStoriesFeedResponse>> getStoriesFeed(
      {required String accessToken, String? url}) async {
    try {
      Options options = Options(headers: {
        'Authorization': 'Bearer $accessToken',
      });
      final response = await dioApiServices.get(
        endPoint: url ?? "/api/v1/stories/feed",
        options: options,
        ignoreBaseUrl: url != null,
      );
      return Right(GetStoriesFeedResponse.fromJson(response));
    } catch (e) {
      return Left(_handleError(e));
    }
  }
}
