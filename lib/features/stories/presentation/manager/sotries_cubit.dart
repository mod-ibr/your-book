import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/network/network_connection_checker.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/data/repo/stories_repo.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_states.dart';

enum StoryMediaType { images, videos, audios }

class StoriesCubit extends Cubit<StoriesStates> {
  final StoriesRepo storiesRepo;
  final PreferencesCubit preferenceCubit;
  final NetworkConnectionChecker networkConnectionChecker;

  StoriesCubit({
    required this.storiesRepo,
    required this.preferenceCubit,
    required this.networkConnectionChecker,
  }) : super(StoriesInitial());

  //* Start New Post Data
  PrivacyGroupValue? storyPrivacy;
  File? images;
  File? videos;
  File? recordFile;
  //* End New Post Data

  Future<void> createStory(
      {required CreateStoryRequestModel createStoryRequestModel}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(StoriesLoading());
      final response = await storiesRepo.createStory(
          createStoryRequestModel: createStoryRequestModel,
          accessToken: preferenceCubit.userToken.toString());
      emit(
        response.fold(
          (failure) => StoriesFailure(failure: failure),
          (right) => StoryIsCreatedSuccessfullyState(),
        ),
      );
    } else {
      emit(
        StoriesFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> getMyStories({
    String? url,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingMyStoriesState());
      final response = await storiesRepo.getMyStories(
        accessToken: preferenceCubit.userToken.toString(),
        url: url,
      );
      emit(
        response.fold(
          (failure) => StoriesFailure(failure: failure),
          (getMyStoriesResponseModel) => MyStoriesIsLoadedSuccessfullyState(
              getMyStoriesResponseModel: getMyStoriesResponseModel),
        ),
      );
    } else {
      emit(
        StoriesFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> getStoriesFeed({
    String? url,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingStoriesFeedState());
      final response = await storiesRepo.getStoriesFeed(
        accessToken: preferenceCubit.userToken.toString(),
        url: url,
      );
      emit(
        response.fold(
          (failure) => StoriesFailure(failure: failure),
          (getStoriesFeedResponse) => StoriesFeedIsLoadedSuccessfullyState(
              getStoriesFeedResponse: getStoriesFeedResponse),
        ),
      );
    } else {
      emit(
        StoriesFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> markStoryAsViewed({
    required String storyId,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      emit(MarkingStoryAsViewedState());
      final response = await storiesRepo.markStoryAsViewed(
        storyId: storyId,
        accessToken: preferenceCubit.userToken.toString(),
      );
      emit(response.fold(
        (failure) => StoriesFailure(failure: failure),
        (right) => StoryIsViewedState(),
      ));
    } else {
      emit(
        StoriesFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> deleteStory({
    required String storyId,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      final response = await storiesRepo.deleteStory(
        storyId: storyId,
        accessToken: preferenceCubit.userToken.toString(),
      );
      emit(response.fold(
        (failure) => StoriesFailure(failure: failure),
        (right) => DeleteStorySuccessState(),
      ));
    } else {
      emit(
        StoriesFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }
}

StoriesCubit getStoriesCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<StoriesCubit>(context, listen: listen);
