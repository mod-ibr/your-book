import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/profile/data/models/get_top_accounts_response/account.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class BlockListView extends StatefulWidget {
  const BlockListView({Key? key}) : super(key: key);

  @override
  State<BlockListView> createState() => _BlockListViewState();
}

class _BlockListViewState extends State<BlockListView> {
  late List<Account> blockedUsers;

  List<Account> filteredAccount = [];

  filterBlockedList(String query) {
    setState(() {
      filteredAccount = blockedUsers
          .where((account) =>
              account.name!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  getBlockedList() async {
    await getProfileCubit(context).getBlockedList();
  }

  @override
  void initState() {
    super.initState();
    getBlockedList();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.block_list,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              // text field
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withOpacity(.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  onChanged: (val) {
                    filterBlockedList(val);
                  },
                  decoration: InputDecoration(
                    hintText: locale.enter_word,
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15),
                      child: SvgPicture.asset(AssetsIcons.searchField),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              BlocConsumer<ProfileCubit, ProfileState>(
                listener: _handleErrorState,
                buildWhen: (oldState, currentState) =>
                    currentState is BlockedListIsLoadedSuccess ||
                    currentState is ProfileLoading,
                builder: (context, state) {
                  if (state is ProfileLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is BlockedListIsLoadedSuccess) {
                    blockedUsers = state.getBlockedListResponse.data.data;
                    filteredAccount = blockedUsers;
                    if (filteredAccount.isNotEmpty) {
                      return Center(
                        child: Text(
                          locale.no_blocked_user,
                          style: theme.textTheme.titleLarge,
                        ),
                      );
                    }
                    return Expanded(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisExtent: 140,
                          mainAxisSpacing: 10,
                        ),
                        // itemCount: filteredAccount.length,
                        itemCount: 6,
                        itemBuilder: (context, index) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: theme.colorScheme.primary,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // image
                              Container(
                                width: 50,
                                height: 50,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(25),
                                  child: CachedNetworkImage(
                                    // imageUrl: filteredAccount[index].avatar!,
                                    imageUrl:
                                        "https://mir-s3-cdn-cf.behance.net/project_modules/2800_opt_1/35af6a41332353.57a1ce913e889.jpg",
                                    placeholder: (_, url) =>
                                        Image.asset(AssetsImages.avatarMale),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              // name
                              Text(
                                // filteredAccount[index].name!,
                                "Muhammad Eid",
                                style: theme.textTheme.titleMedium!.copyWith(
                                    color: theme.colorScheme.background),
                              ),
                              const SizedBox(height: 5),
                              BlocBuilder<ProfileCubit, ProfileState>(
                                  builder: (context, state) {
                                return (state is UnBlockingUserState)
                                    ? Center(
                                        child: SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              color:
                                                  theme.colorScheme.background,
                                            )),
                                      )
                                    : InkWell(
                                        onTap: () {
                                          /// TODO pass user id to this function
                                          // getProfileCubit(context).unblockUser(uid: "${filteredAccount[index].userId}");
                                          getProfileCubit(context)
                                              .unblockUser(uid: "5762");
                                        },
                                        child: SvgPicture.asset(
                                          (state is UnBlockedUserSaccessfulState)
                                              ? AssetsIcons.success
                                              : AssetsIcons.unblock,
                                          width: 20,
                                          height: 20,
                                          colorFilter: ColorFilter.mode(
                                            theme.colorScheme.background,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      );
                              }),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  _handleErrorState(BuildContext context, ProfileState state) {
    final locale = getL10n(context);
    if (state is ProfileFailure) {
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
}
