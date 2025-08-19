import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/error_custom_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/more_popup_menu.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/core/utils/functions/toast_message.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_list_widget.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_tab_bar_widgets/profile_book_tab.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_tab_bar_widgets/profile_favorites_tab.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_view/profile_app_bar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    updateData(context);
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final double appBarHeight = MediaQuery.sizeOf(context).height * 0.5;
    final BookCubit bookCubit = getBookCubit(context);

    List<Widget> tabBarViews = [
      const ProfileBookTab(),
      const PostListWidget(),
      const ProfileFavoritesTab(),
    ];

    return Scaffold(
      backgroundColor: theme.colorScheme.onPrimary,
      extendBody: true,
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          physics: const BouncingScrollPhysics(),
          floatHeaderSlivers: false,
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: appBarHeight,
                floating: false,
                pinned: true,
                centerTitle: true,
                title: Text(
                  locale.profile,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                actions: [
                  IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, kSettingsView);
                      },
                      icon: const Icon(Icons.settings)),
                  const MorePopupMenu(),
                ],
                flexibleSpace: LayoutBuilder(
                  builder: (context, constraints) {
                    return const FlexibleSpaceBar(
                      collapseMode: CollapseMode.none,
                      background: ProfileAppBar(),
                    );
                  },
                ),
              ),
              SliverPersistentHeader(
                floating: false,
                pinned: true,
                delegate: SliverAppBarDelegate(
                  TabBar(
                    labelColor: theme.colorScheme.onSecondary,
                    labelStyle: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                    unselectedLabelColor: theme.colorScheme.surface,
                    tabs: [
                      Tab(text: locale.myBook),
                      Tab(text: locale.myPosts),
                      Tab(text: locale.myFavorites),
                    ],
                  ),
                ),
              ),
            ];
          },
          body: BlocConsumer<BookCubit, BookState>(
            listener: _handleBookStatesListener,
            builder: (context, state) {
              if (state is GetBooksLoading) {
                return const LoadingWidget();
              } else if (state is BookFailure) {
                String errorMessage =
                    mapFailureToMessage(state.failure!, context);
                return ErrorCustomWidget(
                  title: locale.error,
                  error: errorMessage,
                );
              } else if (state is GetBooksSuccess) {
                return TabBarView(
                  physics: const BouncingScrollPhysics(),
                  children: tabBarViews,
                );
              }
              return (bookCubit.listBooksResponse == null)
                  ? Center(
                      child: Text(
                        locale.loading,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.displaySmall,
                      ),
                    )
                  : TabBarView(
                      physics: const BouncingScrollPhysics(),
                      children: tabBarViews,
                    );
            },
          ),
        ),
      ),
    );
  }

  void _handleBookStatesListener(BuildContext context, BookState state) {
    final locale = getL10n(context);

    if (state is BookFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);

      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
    if (state is CreateNewBookSuccess) {
      showShortToast(locale.bookAddedSuccessfully);
      getBookCubit(context).getBooks();
    }
  }

  void updateData(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final BookCubit bookCubit = getBookCubit(context);
    profileCubit.getGeneralInfo();
    bookCubit
      ..getBooks()
      ..getUserCategories();
    getPostsCubit(context).getMyPosts();
  }
}

class SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final theme = Theme.of(context);
    return Container(
      color: theme.colorScheme.onPrimary,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
