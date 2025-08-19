part of 'posts_cubit.dart';

sealed class PostState {}

//* Common States
final class PostInitial extends PostState {}

final class PostLoading extends PostState {}

final class PostsFailure extends PostState {
  final Failure? failure;
  PostsFailure({
    this.failure,
  });
}

final class LoadingSinglePostState extends PostState {}

final class SinglePostIsLoadedState extends PostState {
  final GetPostResponseModel getPostResponseModel;
  SinglePostIsLoadedState({required this.getPostResponseModel});
}

final class LoadingMyPostsState extends PostState {}

final class MyPostsIsLoadedState extends PostState {
  final GetMyPostsResponseModel getMyPostsResponseModel;
  MyPostsIsLoadedState({required this.getMyPostsResponseModel});
}

class ReactingToPostState extends PostState {}
class ReactedOnPostSuccessfullyState extends PostState {}

class LoadingPostReactionsState extends PostState {}
class PostReactionsLoadedSuccessfullyState extends PostState {
  final GetPostReactionModel getPostReactionModel ;
  PostReactionsLoadedSuccessfullyState({required this.getPostReactionModel});
}

//*  Get Activity and moods
final class GetActivityAndMoodsSuccess extends PostState {
  final ResponseActivityAndMoods responseActivityAndMoods;

  GetActivityAndMoodsSuccess({required this.responseActivityAndMoods});
}

//* Create Post
final class CreatePostSuccess extends PostState {}
//* clear post data state
final class ClearPostState extends PostState {}
