import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/home/presentation/widgets/discover_friends_list.dart';
import 'package:yourbook/features/home/presentation/widgets/home_category.dart';
import 'package:yourbook/features/stories/presentation/widgets/home_stories_bar.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/Author.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_card_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBarCustom(actions: [
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, kTrendNowView);
          },
          child: SvgPicture.asset(
            AssetsIcons.hashtag,
            width: 20,
            colorFilter: ColorFilter.mode(theme.colorScheme.background, BlendMode.srcIn),
          ),
        ),
        const Gap(15),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, kNotificationView);
          },
          child: SvgPicture.asset(
            AssetsIcons.notification,
            width: 20,
            colorFilter: ColorFilter.mode(theme.colorScheme.background, BlendMode.srcIn),
          ),
        ),
        const Gap(15),
      ]),
      body: ViewBody(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Stories Section
              const StoriesBarHome(),
              const Gap(10),
              //categories
              const HomeCategoryBuilder(),

              const Gap(10),
              // posts feeed
              PostCardWidget(
                post: Post(
                  id: 23,
                  content: "i have some books if anyone need to read it, contact me",
                  createdAt: "2024-03-10T17:54:17.000000Z",
                  author: Author.fromJson({
                    "id": 5762,
                    "name": "Mohamed A. Hassan",
                    "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
                  }),
                ),
              ),
              PostCardWidget(
                post: Post(
                  id: 23,
                  content: "i have some books if anyone need to read it, contact me",
                  createdAt: "2024-03-10T17:54:17.000000Z",
                  author: Author.fromJson({
                    "id": 5762,
                    "name": "Mohamed A. Hassan",
                    "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
                  }),
                ),
              ),
              const HomeDiscoverFriendsBuilder(),
              PostCardWidget(
                post: Post(
                  id: 23,
                  content: "i have some books if anyone need to read it, contact me",
                  createdAt: "2024-03-10T17:54:17.000000Z",
                  author: Author.fromJson({
                    "id": 5762,
                    "name": "Mohamed A. Hassan",
                    "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
                  }),
                ),
              ),
              PostCardWidget(
                post: Post(
                  id: 23,
                  content: "i have some books if anyone need to read it, contact me",
                  createdAt: "2024-03-10T17:54:17.000000Z",
                  author: Author.fromJson({
                    "id": 5762,
                    "name": "Mohamed A. Hassan",
                    "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
