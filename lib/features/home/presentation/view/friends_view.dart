import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/home/data/models/get_friend_request_response/get_friend_request_response.dart';
import 'package:yourbook/features/home/presentation/manager/home_cubit.dart';
import 'package:yourbook/features/home/presentation/manager/home_state.dart';
import 'package:yourbook/features/home/presentation/widgets/discover_friends_view.dart';
import 'package:yourbook/features/home/presentation/widgets/friend_requests_list.dart';
import 'package:yourbook/features/profile/data/models/get_top_accounts_response/account.dart';

class FriendsView extends StatefulWidget {
  const FriendsView({super.key});

  @override
  State<FriendsView> createState() => _FriendsViewState();
}

class _FriendsViewState extends State<FriendsView> {
  bool isDiscoverFriends = true;
  List<Account> filteredAccount = [];
  final ScrollController scrollController = ScrollController();
  late Data getFriendRequestResponseData;

  filteredFriendRequestsList(String query) {
    setState(() {
      filteredAccount = getFriendRequestResponseData.data
          .where((account) =>
              account.name!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  getFriendRequests() {
    getHomeCubit(
      context,
    ).getFriendRequestsList();
  }

  void _scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange) {
      loadMoreData();
    }
  }

  void loadMoreData() async {
    if (getFriendRequestResponseData.nextPageUrl != null) {
      await getHomeCubit(context).getFriendRequestsList(
          endPoint: getFriendRequestResponseData.nextPageUrl);
    }
  }

  @override
  void initState() {
    getFriendRequests();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBarCustom(
        title:
            isDiscoverFriends ? locale.discoverFriends : locale.friend_requests,
        centerTitle: true,
        automaticallyImplyLeading: true,
        actions: [
          InkWell(
            onTap: () {
              showBottomSheetCustom(
                  context: context,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Filter User',
                            style: theme.textTheme.titleMedium!.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurface),
                          ),
                        ],
                      ),
                    ],
                  ));
            },
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(AssetsIcons.searchfilter),
            ),
          )
        ],
      ),
      body: DefaultTabController(
        length: 2,
        child: ViewBody(
          child: BlocConsumer<HomeCubit, HomeState>(
            listener: _handleErrorState,
            buildWhen: (previousState, currentState) =>
                currentState is LoadingFriendRequestsState ||
                currentState is FriendRequestsIsLoadedState,
            builder: (context, state) {
              if (state is LoadingFriendRequestsState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is FriendRequestsIsLoadedState) {
                getFriendRequestResponseData =
                    state.getFriendRequestResponse.data;
                filteredAccount.addAll(getFriendRequestResponseData.data);
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // tab bar ( discover friends and friend requests)
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: size.width * .1, vertical: 10),
                      child: TabBar(
                        onTap: (value) {
                          setState(() {
                            isDiscoverFriends = value == 0;
                          });
                        },
                        labelPadding:
                            const EdgeInsets.only(bottom: 10, right: 10),
                        tabs: [
                          Text(
                            locale.discoverFriends,
                            style: theme.textTheme.titleSmall!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            locale.friend_requests,
                            style: theme.textTheme.titleSmall!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    // search text field
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      margin: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 20),
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: theme.colorScheme.onTertiary.withOpacity(.05),
                      ),
                      child: TextField(
                        onChanged: (val) {
                          if (!isDiscoverFriends) {
                            filteredFriendRequestsList(val);
                          }
                        },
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
                    // tab view
                    Expanded(
                      child: TabBarView(children: [
                        const DiscoverFriendsView(),
                        FriendRequestList(
                            friendRequestsList: filteredAccount,
                            scrollController: scrollController,
                            scrollListener: _scrollListener),
                      ]),
                    ),
                  ],
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }

  _handleErrorState(BuildContext context, HomeState state) {
    final locale = getL10n(context);
    if (state is HomeFailure) {
      String errorMessage = mapFailureToMessage(state.failure, context);
      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }
}
