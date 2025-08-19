import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_cubit.dart';
import 'package:yourbook/features/chat/presentation/view/chat.dart';
import 'package:yourbook/features/home/presentation/view/home_view.dart';
import 'package:yourbook/features/profile/presentation/views/profile_view.dart';
import 'package:yourbook/features/search/presentation/view/search_view.dart';

part 'app_main_state.dart';

class AppMainCubit extends Cubit<AppMainState> {
  AppMainCubit() : super(AppMainInitialState());

  //* For Bottom Nav Bar and FAB Handler
  int bottomNavIndex = 0;
  final List<Widget> pages = [
    const HomeView(),
    BlocProvider(
      create: (_) => UIHandlerCubit(),
      child: const ChatView(),
    ),
    const SearchView(),
    const ProfileView(),
  ];
  Map<String, String> getTabsIcons(BuildContext context) {
    final locale = getL10n(context);
    return {
      locale.home: AssetsIcons.home,
      locale.chats: AssetsIcons.chats,
      locale.search: AssetsIcons.search,
      locale.profile: AssetsIcons.profile,
    };
  }

  void showPageByIndex(int index) {
    bottomNavIndex = index;
    emit(ChangePageState());
  }

  //* For FAB buttons Handler
  bool _isFabVisible = false;
  bool get isFabVisible => _isFabVisible;
  void toggleFabVisibility() {
    _isFabVisible = !_isFabVisible;
    emit(ToggleFabState(isFabVisible: _isFabVisible));
  }
}

AppMainCubit getAppMainCubit(BuildContext context) =>
    BlocProvider.of<AppMainCubit>(context, listen: false);
