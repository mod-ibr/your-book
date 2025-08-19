import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/localization/l10n.dart';
import '../../../../../core/constants/assets/assets_images.dart';
import '../../../../../core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import '../../../../profile/presentation/manager/profile_cubit/profile_cubit.dart';
import '../../manager/posts_cubit/posts_cubit.dart';

class TagFriendsPost extends StatefulWidget {
  const TagFriendsPost({super.key});

  @override
  State<TagFriendsPost> createState() => _TagFriendsPostState();
}

class _TagFriendsPostState extends State<TagFriendsPost> {
  late final TextEditingController linkController;
  late final PostsCubit postsCubit;
  final FocusNode linkFocusNode = FocusNode();
  @override
  void initState() {
    postsCubit = getPostsCubit(context);
    getProfileCubit(context).getFriendsList();
    linkController = TextEditingController(text: '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tag Friends',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              TextFormFieldCustom(
                hintText: locale.searchUserName,
                controller: linkController,
                focusNode: linkFocusNode,
              ),
              const SizedBox(height: 20),
              if (state is FriendsListLoadedSuccess) ...{
                ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    // controller: scrollController,
                    itemCount: state.getFriendsListResponse.data?.data?.length,
                    itemBuilder: (context, index) {
                      var user =
                          state.getFriendsListResponse.data!.data?[index];

                      return ListTile(
                        onTap: () {
                          postsCubit.taggedFriends.add(user!);
                          setState(() {});
                          Navigator.pop(context);
                        },
                        horizontalTitleGap: 10,
                        leading: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: CachedNetworkImage(
                              // imageUrl: filteredAccount[index].avatar!,
                              imageUrl: user?.avatar ?? '',
                              placeholder: (_, url) =>
                                  Image.asset(AssetsImages.avatarMale),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: Text(user?.name ?? ''),
                      );
                    }),
              }
            ],
          ),
        );
      },
    );
  }

  // void _validate(context) {
  //   final locale = getL10n(context);
  //   if (linkController.text.isEmpty ||
  //       !validateLink(linkController.text.trim())) {
  //     showAwesomeDialog(
  //       context,
  //       title: locale.warning,
  //       content: locale.pleaseEnterValidLink,
  //       dialogType: DialogType.warning,
  //       btnOkOnPress: () {},
  //     );
  //   } else {
  //     attachLink(context);
  //   }
  // }
}
