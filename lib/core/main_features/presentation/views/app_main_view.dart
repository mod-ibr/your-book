import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/main_cubit/app_main_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/add_new_book.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_nav_bar_btn_tab.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/fab_icon_btn.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/core/utils/functions/keyboard_status.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/privacy_setting_pop_up/privacy_setting_pop_up.dart';

class AppMainView extends StatefulWidget {
  const AppMainView({super.key});

  @override
  State<AppMainView> createState() => _AppMainViewState();
}

class _AppMainViewState extends State<AppMainView> {
  bool circleButtonToggle = false;
  @override
  void initState() {
    getBookCubit(context).getUserCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appMainCubit = getAppMainCubit(context);
    final theme = Theme.of(context);
    final Map<String, String> tabsIcons = appMainCubit.getTabsIcons(context);

    final size = MediaQuery.sizeOf(context);
    final double fabRadius = size.width * 0.16;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) => _handleAuthStates(state, context),
      child: BlocBuilder<AppMainCubit, AppMainState>(
        builder: (context, state) {
          return WillPopScope(
            onWillPop: () async {
              if (appMainCubit.isFabVisible) {
                appMainCubit.toggleFabVisibility();
                return false;
              }
              return true;
            },
            child: GestureDetector(
              onTap: () {
                if (appMainCubit.isFabVisible) {
                  appMainCubit.toggleFabVisibility();
                }
              },
              child: Scaffold(
                resizeToAvoidBottomInset: true,
                backgroundColor: theme.colorScheme.onPrimary,
                body: Stack(
                  children: [
                    appMainCubit.pages[appMainCubit.bottomNavIndex],
                    ...fabBtnList(),
                  ],
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerDocked,
                floatingActionButton: Visibility(
                  visible: !isKeyboardVisible(context: context),
                  child: SizedBox(
                    width: fabRadius,
                    height: fabRadius,
                    child: FloatingActionButton(
                      backgroundColor: theme.colorScheme.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(size.width)),
                      onPressed: () => appMainCubit.toggleFabVisibility(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Icon(
                            (appMainCubit.isFabVisible)
                                ? Icons.close
                                : Icons.add,
                            color: theme.colorScheme.tertiary,
                            size: size.width * 0.08,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                bottomNavigationBar: AnimatedBottomNavigationBar.builder(
                  itemCount: tabsIcons.length,
                  tabBuilder: (index, isActive) {
                    final tabLabel = tabsIcons.keys.elementAt(index);
                    final tabIcon = tabsIcons[tabLabel];
                    return BottomNavBarBtnTab(
                      iconData: tabIcon!,
                      label: tabLabel,
                      isActive: isActive,
                    );
                  },
                  blurEffect: true,
                  scaleFactor: 2,
                  elevation: 2,
                  height: size.height * 0.1,
                  notchMargin: fabRadius * 0.2,
                  activeIndex: appMainCubit.bottomNavIndex,
                  borderColor: theme.colorScheme.surface,
                  borderWidth: 0.8,
                  gapLocation: GapLocation.center,
                  notchSmoothness: NotchSmoothness.smoothEdge,
                  onTap: (index) => appMainCubit.showPageByIndex(index),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleAuthStates(AuthState state, BuildContext context) {
    final locale = getL10n(context);
    if (state is AuthLoggedOut) {
      // Navigator.pushNamedAndRemoveUntil(
      //     context, kLanguageView, (route) => false);
    }
    if (state is AuthFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);

      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }

  List<Widget> fabBtnList() {
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    final appMainCubit = getAppMainCubit(context);

    double start = size.width * 0.14;
    return [
      //* For Story
      Positioned(
        right: start,
        bottom: size.height * 0.05,
        child: FabIconBtn(
          title: locale.post,
          icon: AssetsIcons.post,
          onTap: () {
            if (appMainCubit.isFabVisible) {
              appMainCubit.toggleFabVisibility();
            }
            // Do your function here....
            Navigator.pushNamed(context, kAddPostView);
          },
        ),
      ),

      //* For Story
      Positioned(
        left: start,
        bottom: size.height * 0.05,
        child: FabIconBtn(
          title: locale.story,
          icon: AssetsIcons.story,
          onTap: () {
            if (appMainCubit.isFabVisible) {
              appMainCubit.toggleFabVisibility();
            }
            // Do your function here....
            showModalBottomSheet(
                context: context,
                builder: (_) => PrivacySettingPopUp(
                      title: locale.chooseStoryType,
                      type: ProfileSettingPopUpTypes.storyType,
                    ));
          },
        ),
      ),

      //* For Book
      Positioned(
        left: size.width * 0.5 - (size.width * 0.24 / 2),
        bottom: size.height * 0.1,
        child: FabIconBtn(
          title: locale.book,
          icon: AssetsIcons.book,
          onTap: () {
            if (appMainCubit.isFabVisible) {
              appMainCubit.toggleFabVisibility();
            }
            showBottomSheetCustom(
              context: context,
              child: const AddNewBook(),
            );
          },
        ),
      ),
    ];
  }
}
