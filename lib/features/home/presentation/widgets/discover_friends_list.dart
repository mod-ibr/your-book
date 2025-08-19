import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/app_router.dart';

class HomeDiscoverFriendsBuilder extends StatelessWidget {
  const HomeDiscoverFriendsBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final locale = getL10n(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Text(
                locale.discoverFriends,
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, kFriendsView);
                },
                child: Row(
                  children: [
                    Text(
                      locale.seeAll,
                      style: theme.textTheme.titleSmall!
                          .copyWith(color: theme.colorScheme.primary),
                    ),
                    const Gap(10),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 12, color: theme.colorScheme.primary),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                height: 90,
                width: width * .55,
                margin: const EdgeInsets.all(7),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 22,
                          backgroundImage: AssetImage(AssetsImages.avatarMale),
                        ),
                        const Gap(10),
                        Expanded(
                          child: Text(
                            'Mohammed Ali',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.background),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SvgPicture.asset(
                          AssetsIcons.addFriend,
                          width: 22,
                          colorFilter: ColorFilter.mode(
                              theme.colorScheme.background, BlendMode.srcIn),
                        ),
                        const Gap(20),
                        SvgPicture.asset(
                          AssetsIcons.chats,
                          colorFilter: ColorFilter.mode(
                              theme.colorScheme.background, BlendMode.srcIn),
                        ),
                        const Gap(20),
                        SvgPicture.asset(
                          AssetsIcons.favorite,
                          width: 22,
                          colorFilter: ColorFilter.mode(
                              theme.colorScheme.background, BlendMode.srcIn),
                        ),
                        const Gap(20),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
