import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/network/network_connection_checker.dart';
import 'package:yourbook/core/services/failures/failure.dart';
import 'package:yourbook/features/home/data/repo/home_repo.dart';
import 'package:yourbook/features/home/presentation/manager/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;
  final NetworkConnectionChecker networkConnectionChecker;

  final PreferencesCubit preferencesCubit;

  HomeCubit({
    required this.homeRepo,
    required this.preferencesCubit,
    required this.networkConnectionChecker,
  }) : super(InitialHomeState());

  Future<void> getFriendRequestsList({String? endPoint}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(LoadingFriendRequestsState());
      final response = await homeRepo.getFriendRequestResponse(
        accessToken: preferencesCubit.userToken.toString(),
        endPoint: endPoint,
      );
      emit(
        response.fold(
          (failure) => HomeFailure(failure: failure),
          (friendRequestList) => FriendRequestsIsLoadedState(
            getFriendRequestResponse: friendRequestList,
          ),
        ),
      );
    } else {
      emit(
        HomeFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> sendFriendRequest({required String userId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(SendingFriendRequest());
      final response = await homeRepo.sendFriendRequest(
        accessToken: preferencesCubit.userToken.toString(),
        id: userId,
      );
      emit(
        response.fold(
          (failure) => HomeFailure(failure: failure),
          (friendRequestList) => FriendRequestIsSent(),
        ),
      );
    } else {
      emit(
        HomeFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> acceptFriendRequest({required String userId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(AcceptingFriendRequest());
      final response = await homeRepo.acceptFriendRequest(
        accessToken: preferencesCubit.userToken.toString(),
        id: userId,
      );
      emit(
        response.fold(
          (failure) => HomeFailure(failure: failure),
          (friendRequestList) => FriendRequestIsAccepted(),
        ),
      );
    } else {
      emit(
        HomeFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }

  Future<void> cancelFriendRequest({required String userId}) async {
    if (await networkConnectionChecker.isConnected) {
      emit(CancelingFriendRequest());
      final response = await homeRepo.denyFriendRequest(
        accessToken: preferencesCubit.userToken.toString(),
        id: userId,
      );
      emit(
        response.fold(
          (failure) => HomeFailure(failure: failure),
          (friendRequestList) => FriendRequestIsCanceled(),
        ),
      );
    } else {
      emit(
        HomeFailure(
          failure: const Failure(
            exceptionType: NetworkExpMsgCodes.noInternetConnectionExpCode,
          ),
        ),
      );
    }
  }
}

HomeCubit getHomeCubit(BuildContext context, {bool listen = false}) =>
    BlocProvider.of<HomeCubit>(context, listen: listen);
