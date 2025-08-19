import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/home/presentation/widgets/custom_search_field.dart';
import 'package:yourbook/features/search/presentation/widgets/all_search.dart';
import 'package:yourbook/features/search/presentation/widgets/audio_search.dart';
import 'package:yourbook/features/search/presentation/widgets/category_search.dart';
import 'package:yourbook/features/search/presentation/widgets/hashtag_search.dart';
import 'package:yourbook/features/search/presentation/widgets/photos_search.dart';
import 'package:yourbook/features/search/presentation/widgets/posts_search.dart';
import 'package:yourbook/features/search/presentation/widgets/users_search.dart';
import 'package:yourbook/features/search/presentation/widgets/videos_search.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return DefaultTabController(
      length: 8,
      child: Scaffold(
        appBar: AppBarCustom(
          title: locale.search,
          centerTitle: true,
        ),
        body: ViewBody(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const CustomSearchField(),
              TabBar(
                labelStyle: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
                unselectedLabelStyle: theme.textTheme.titleSmall,
                isScrollable: true,
                tabs: [
                  Tab(text: locale.all),
                  Tab(text: locale.category),
                  Tab(text: locale.posts),
                  Tab(text: locale.photos),
                  Tab(text: locale.videos),
                  Tab(text: locale.audio),
                  Tab(text: locale.users),
                  Tab(text: locale.hashtag),
                  // Tab(text: locale.location),
                ],
              ),
              const Gap(15),
              const Expanded(
                  child: TabBarView(children: [
                AllSearchBuilder(),
                CategorySearchBuilder(),
                PostsSearchBuilder(),
                PhotosSearchBuilder(),
                VideosSearchBuilder(),
                AudiosSearchBuilder(),
                UsersSearchBuilder(),
                HashtagSearchBuilder(),
                // UsersSearchBuilder(),
              ]))
            ],
          ),
        ),
      ),
    );
  }
}
