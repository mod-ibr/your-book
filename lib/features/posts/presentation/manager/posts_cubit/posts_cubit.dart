import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/posts/data/model/get_my_posts_response/GetMyPostsResponseModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/GetPostReactionModel.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/GetPostResponseModel.dart';
import 'package:yourbook/features/posts/data/model/request_create_post/request_create_post.dart';
import 'package:yourbook/features/posts/data/model/response_activity_and_moods/response_activity_and_moods.dart';
import 'package:yourbook/features/posts/data/repo/posts_repo.dart';
import 'package:yourbook/features/profile/data/models/get_friends_list_response/datum.dart';

import '../../../../../core/network/network_connection_checker.dart';

part 'posts_state.dart';

enum PostReactions { like, love }

enum PostMediaType { images, videos , audios}

// enum PrivacyGroupValue { public, private, friend }

List<Color> textPostColors = [
  const Color(0x00000000), // empty
  const Color(0xFFFF0000), // Red
  const Color(0xFF00FF00), // Green
  const Color(0xFF0000FF), // Blue
  const Color(0xFFFFFF00), // Yellow
  const Color(0xFF800080), // Purple
  const Color(0xFF000080), // Navy
  const Color(0xFF00FFFF), // Cyan
  const Color(0xFFFF00FF), // Magenta
  const Color(0xFF000000), // Black
  const Color(0xFF808080), // Gray
  const Color(0xFFFFA500), // Orange
  const Color(0xFFFFC0CB), // Pink
  const Color(0xFFA52A2A), // Brown
  const Color(0xFF008080), // Teal
];

class PostsCubit extends Cubit<PostState> {
  final PostsRepo postsRepo;
  final PreferencesCubit preferenceCubit;
  final NetworkConnectionChecker networkConnectionChecker;

  PostsCubit({
    required this.postsRepo,
    required this.preferenceCubit,
    required this.networkConnectionChecker,
  }) : super(PostInitial());

  //* Start New Post Data
  String? content;
  PrivacyGroupValue? privacy;
  bool? showInFeed;
  int? moodId;
  String? location;
  String? shareLink;
  Color? selectedColor;
  Set<Datum> taggedFriends = {};
  Set<BookData> taggedBooks = {};
  List<File> images = [];
  List<File> videos = [];
  File? recordFile;

  //* End New Post Data
  clearPostData() {
    content = null;
    privacy = null;
    showInFeed = null;
    selectedColor = null;
    moodId = null;
    location = null;
    shareLink = null;
    taggedFriends = {};
    taggedBooks = {};
    images = [];
    videos = [];
    emit(ClearPostState());
  }

  Future<void> getPost({required String postId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingSinglePostState());
      final response = await postsRepo.getPost(
        postId: postId,
        token: preferenceCubit.userToken.toString(),
      );
      emit(
        response.fold(
          (failure) => PostsFailure(failure: failure),
          (getPostResponseModel) => SinglePostIsLoadedState(
            getPostResponseModel: getPostResponseModel,
          ),
        ),
      );
    } else {
      emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  //* For API calls

  // get Activity and moods API call
  Future<void> getActivityAndMoods() async {
    if (await networkConnectionChecker.isConnected) {
      emit(PostLoading());
      var result = await postsRepo.getActivityAndMoods(
        accessToken: preferenceCubit.userToken.toString(),
      );
      result.fold(
        (failure) => emit(PostsFailure(failure: failure)),
        (activityAndMoods) async {
          emit(
            GetActivityAndMoodsSuccess(
              responseActivityAndMoods: activityAndMoods,
            ),
          );
        },
      );
    } else {
      return emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> getMyPosts({String? url}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingMyPostsState());
      final response = await postsRepo.getMyPosts(
        token: preferenceCubit.userToken.toString(),
        url: url,
      );
      emit(
        response.fold(
          (failure) => PostsFailure(failure: failure),
          (getMyPostsResponseModel) => MyPostsIsLoadedState(
              getMyPostsResponseModel: getMyPostsResponseModel),
        ),
      );
    } else {
      emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> reactToPost(
      {required String postId, required String reaction}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(ReactingToPostState());
      final response = await postsRepo.reactToPost(
        token: preferenceCubit.userToken.toString(),
        reaction: reaction,
        postId: postId,
      );
      emit(
        response.fold(
          (failure) => PostsFailure(failure: failure),
          (getMyPostsResponseModel) => ReactedOnPostSuccessfullyState(),
        ),
      );
    } else {
      emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> getPostReactions({required String postId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingPostReactionsState());
      final response = await postsRepo.getPostReaction(
        token: preferenceCubit.userToken.toString(),
        postId: postId,
      );
      emit(
        response.fold(
          (failure) => PostsFailure(failure: failure),
          (getPostReactionModel) => PostReactionsLoadedSuccessfullyState(
              getPostReactionModel: getPostReactionModel),
        ),
      );
    } else {
      emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  //Create Post API call
  Future<void> createPost({
    required RequestCreatePost requestCreatePost,
  }) async {
    if (await networkConnectionChecker.isConnected) {
      emit(PostLoading());

      var result = await postsRepo.createPost(
        accessToken: preferenceCubit.userToken.toString(),
        requestCreatePost: requestCreatePost,
      );
      result.fold(
        (failure) => emit(PostsFailure(failure: failure)),
        (responseCreatePost) async {
          emit(CreatePostSuccess());
        },
      );
    } else {
      return emit(
        PostsFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  //* For UI handler
  void attachLink(String link) {
    shareLink = link;
    emit(PostInitial());
  }

  void attachAudio(File recordFile) {
    this.recordFile = recordFile;
    emit(PostInitial());
  }
}

PostsCubit getPostsCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<PostsCubit>(context, listen: listen);
