import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/home/presentation/manager/home_cubit.dart';
import 'package:yourbook/features/home/presentation/manager/home_state.dart';
import 'package:yourbook/features/profile/data/models/get_top_accounts_response/account.dart';

class FriendRequestList extends StatefulWidget {
  const FriendRequestList({
    Key? key,
    required this.friendRequestsList,
    required this.scrollController,
    required this.scrollListener,
  }) : super(key: key);
  final List<Account> friendRequestsList;
  final ScrollController scrollController;

  final Function() scrollListener;

  @override
  State<FriendRequestList> createState() => _FriendRequestListState();
}

class _FriendRequestListState extends State<FriendRequestList> {
  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(widget.scrollListener);
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return widget.friendRequestsList.isNotEmpty
        ? Center(
            child: Text(
              locale.no_friend_requests_available,
              style: theme.textTheme.titleLarge,
            ),
          )
        : Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.builder(
              controller: widget.scrollController,
              itemCount: 3,
              // itemCount: widget.friendRequestsList.length,
              itemBuilder: (context, index) => SizedBox(
                height: 50,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 0),
                  // title: Text(widget.friendRequestsList[index].name!),
                  title: const Text("Muhammad Eid"),
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl:
                            "https://th.bing.com/th/id/OIP.hLTThhxHPeGqFQVjpD1-hwHaE8?rs=1&pid=ImgDetMain",
                        placeholder: (_, url) =>
                            Image.asset(AssetsImages.avatarMale),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  trailing: BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // accept text button
                        (state is AcceptingFriendRequest)
                            ? const Center(
                                child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator()),
                              )
                            : InkWell(
                                onTap: () {
                                  // getHomeCubit(context).acceptFriendRequest(userId: "${widget.friendRequestsList[index].userId}");
                                  getHomeCubit(context)
                                      .acceptFriendRequest(userId: "5762");
                                },
                                child: Text(
                                  locale.accept,
                                  style: theme.textTheme.titleSmall!.copyWith(
                                      color: theme.colorScheme.primary),
                                ),
                              ),
                        const Gap(10),
                        // cancel text button
                        (state is CancelingFriendRequest)
                            ? const Center(
                                child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator()),
                              )
                            : InkWell(
                                onTap: () {
                                  // getHomeCubit(context).cancelFriendRequest(userId: "${widget.friendRequestsList[index].userId}");
                                  getHomeCubit(context)
                                      .cancelFriendRequest(userId: "5762");
                                },
                                child: Text(
                                  locale.delete,
                                  style: theme.textTheme.titleSmall!
                                      .copyWith(color: theme.colorScheme.error),
                                ),
                              ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          );
  }
}
