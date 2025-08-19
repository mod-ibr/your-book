import 'package:dartz/dartz.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/data/models/get_stories/GetStoriesResponseModel.dart';
import 'package:yourbook/features/stories/data/models/get_stories_feed/GetStoriesFeed.dart';

abstract class StoriesRepo {
  Future<Either<Failure, Unit>> createStory(
      {required CreateStoryRequestModel createStoryRequestModel,
      required String accessToken});

  Future<Either<Failure, GetStoriesFeedResponse>> getStoriesFeed({
    required String accessToken,
    String? url,
  });
  Future<Either<Failure, GetStoriesResponseModel>> getMyStories({
    required String accessToken,
    String? url,
  });
  Future<Either<Failure, void>> markStoryAsViewed(
      {required String storyId, required String accessToken});
  Future<Either<Failure, void>> deleteStory(
      {required String storyId, required String accessToken});
}
