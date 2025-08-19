part of 'app_main_cubit.dart';

sealed class AppMainState {}

final class AppMainInitialState extends AppMainState {}

final class ChangePageState extends AppMainState {}

final class ToggleFabState extends AppMainState {
  final bool isFabVisible;

  ToggleFabState({required this.isFabVisible});
}
