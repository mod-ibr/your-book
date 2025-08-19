import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/features/home/data/dummy-data/category.dart';
import 'package:yourbook/features/home/presentation/manager/home_cubit.dart';
import 'package:yourbook/features/home/presentation/manager/home_state.dart';

class DiscoverFriendsView extends StatelessWidget {
  const DiscoverFriendsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    return GridView.builder(
      itemCount: categories.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemBuilder: (context, index) {
        return InkWell(
            onTap: () {},
            child: Container(
              height: 90,
              width: size.width * .5,
              margin: const EdgeInsets.all(7),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(10)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage(AssetsImages.avatarMale),
                      ),
                      const Gap(10),
                      Text(
                        'Mohammed Ali',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.background),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      BlocBuilder<HomeCubit, HomeState>(
                          builder: (context, state) {
                        return (state is SendingFriendRequest)
                            ? Center(
                                child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: theme.colorScheme.background,
                                    )),
                              )
                            : InkWell(
                                onTap: () {
                                  /// TODO pass user id to this function
                                  getHomeCubit(context)
                                      .sendFriendRequest(userId: "5740");
                                },
                                child: SvgPicture.asset(
                                  (state is FriendRequestIsSent)
                                      ? AssetsIcons.success
                                      : AssetsIcons.addFriend,
                                  width: 22,
                                  colorFilter: ColorFilter.mode(
                                      theme.colorScheme.background,
                                      BlendMode.srcIn),
                                ),
                              );
                      }),
                      SvgPicture.asset(
                        AssetsIcons.chats,
                        colorFilter: ColorFilter.mode(
                            theme.colorScheme.background, BlendMode.srcIn),
                      ),
                      SvgPicture.asset(
                        AssetsIcons.favorite,
                        width: 22,
                        colorFilter: ColorFilter.mode(
                            theme.colorScheme.background, BlendMode.srcIn),
                      ),
                    ],
                  )
                ],
              ),
            ));
      },
    );
  }
}
