import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_card_widget.dart';

class TrendDetailsView extends StatelessWidget {
  const TrendDetailsView({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: title,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: theme.colorScheme.onTertiary.withOpacity(.05),
              ),
              child: TextField(
                onChanged: (val) {},
                decoration: InputDecoration(
                    hintText: locale.search,
                    hintStyle: theme.textTheme.bodyLarge,
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(AssetsIcons.searchField),
                    )),
              ),
            ),
            PostCardWidget(
              post: Post(
                id: 23,
                content: "i have some books if anyone need to read it, contact me",
                createdAt: "2024-03-10T17:54:17.000000Z",
              ),),
            PostCardWidget(
              post: Post(
                id: 23,
                content: "i have some books if anyone need to read it, contact me",
                createdAt: "2024-03-10T17:54:17.000000Z",
              ),),
            PostCardWidget(
              post: Post(
                id: 23,
                content: "i have some books if anyone need to read it, contact me",
                createdAt: "2024-03-10T17:54:17.000000Z",
              ),),
          ],
        ),
      ),
    );
  }
}
