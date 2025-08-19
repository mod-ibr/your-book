import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/stories/data/models/get_stories/GetStoriesResponseModel.dart';
import 'package:yourbook/features/stories/data/models/get_stories_feed/GetStoriesFeed.dart';

abstract class StoriesStates {}

//* Common States
final class StoriesInitial extends StoriesStates {}

final class StoriesLoading extends StoriesStates {}

final class StoriesFailure extends StoriesStates {
  final Failure? failure;
  StoriesFailure({
    this.failure,
  });
}

class CreatingStoryState extends StoriesStates {}

class StoryIsCreatedSuccessfullyState extends StoriesStates {}

class LoadingMyStoriesState extends StoriesStates {}

class MyStoriesIsLoadedSuccessfullyState extends StoriesStates {
  final GetStoriesResponseModel getMyStoriesResponseModel;
  MyStoriesIsLoadedSuccessfullyState({required this.getMyStoriesResponseModel});
}

class MarkingStoryAsViewedState extends StoriesStates {}

class StoryIsViewedState extends StoriesStates {}

// delete
class DeleteStorySuccessState extends StoriesStates {}

class LoadingStoriesFeedState extends StoriesStates {}

class StoriesFeedIsLoadedSuccessfullyState extends StoriesStates {
  final GetStoriesFeedResponse getStoriesFeedResponse;
  StoriesFeedIsLoadedSuccessfullyState({required this.getStoriesFeedResponse});
}
