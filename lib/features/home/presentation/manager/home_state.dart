import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/home/data/models/get_friend_request_response/get_friend_request_response.dart';

abstract class HomeState {}

class InitialHomeState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeFailure extends HomeState {
  final Failure failure;
  HomeFailure({required this.failure});
}

class LoadingFriendRequestsState extends HomeState {}

class FriendRequestsIsLoadedState extends HomeState {
  final GetFriendRequestResponse getFriendRequestResponse;
  FriendRequestsIsLoadedState({required this.getFriendRequestResponse});
}

class SendingFriendRequest extends HomeState {}

class FriendRequestIsSent extends HomeState {}

class AcceptingFriendRequest extends HomeState {}

class FriendRequestIsAccepted extends HomeState {}

class CancelingFriendRequest extends HomeState {}

class FriendRequestIsCanceled extends HomeState {}
