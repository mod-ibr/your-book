import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/privacy_setting_pop_up/privacy_setting_pop_up.dart';
import 'package:yourbook/features/stories/data/models/StoryModel.dart';
import 'package:yourbook/features/stories/data/models/get_stories/GetStoriesResponseModel.dart';
import 'package:yourbook/features/stories/data/models/get_stories_feed/GetStoriesFeed.dart';
import 'package:yourbook/features/stories/data/models/get_stories_feed/user_story_data.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_states.dart';
import 'package:yourbook/features/stories/presentation/view/story_view.dart';

class StoriesBarHome extends StatefulWidget {
  const StoriesBarHome({Key? key}) : super(key: key);

  @override
  State<StoriesBarHome> createState() => _StoriesBarHomeState();
}

class _StoriesBarHomeState extends State<StoriesBarHome> {
  List<StoryModel> myStories = [];
  List<UserStoryData> stories = [];
  bool isMyStories = true;
  late GetStoriesResponseModel getMyStoriesResponseModel;

  late GetStoriesFeedResponse getStoriesFeedResponse;

  getStories() {
    getStoriesCubit(context).getMyStories();
  }

  @override
  void initState() {
    getStories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return BlocConsumer<StoriesCubit, StoriesStates>(
      listener: storiesListenerHandler,
      buildWhen: (oldState, newState) =>
          newState is MyStoriesIsLoadedSuccessfullyState ||
          newState is StoriesFeedIsLoadedSuccessfullyState ||
          newState is LoadingMyStoriesState ||
          newState is LoadingStoriesFeedState,
      builder: (context, state) {
        if (state is LoadingMyStoriesState ||
            state is LoadingStoriesFeedState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is MyStoriesIsLoadedSuccessfullyState) {
          getMyStoriesResponseModel = state.getMyStoriesResponseModel;
          if (getMyStoriesResponseModel.data != null && myStories.isEmpty) {
            myStories.addAll(getMyStoriesResponseModel.data!.stories!);
          }
          return SizedBox(
            height: 120,
            child: Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (_) => PrivacySettingPopUp(
                              title: locale.chooseStoryType,
                              type: ProfileSettingPopUpTypes.storyType,
                            ));
                  },
                  child: SizedBox(
                    width: 70,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //story image
                        Container(
                            width: 70,
                            height: 70,
                            padding: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: theme.colorScheme.primary, width: 2),
                            ),
                            child: const Icon(Icons.add)),
                        const SizedBox(
                          height: 5,
                        ),
                        Text(
                          'Add Story',
                          style:
                              Theme.of(context).textTheme.titleSmall!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                if (myStories.isNotEmpty)
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => StoriesViewScreen(
                                    userStories: myStories,
                                    storyBackgroundColor:
                                        theme.colorScheme.primary,
                                  )));
                    },
                    child: SizedBox(
                      width: 80,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //story image
                          Container(
                            width: 70,
                            height: 70,
                            padding: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: theme.colorScheme.primary, width: 2),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(42),
                              child: myStories.first.author!.avatar == null
                                  ? SvgPicture.asset(AssetsImages.avatarMale)
                                  : CachedNetworkImage(
                                      imageUrl: myStories.first.author!.avatar!,
                                      placeholder: (context, url) =>
                                          SvgPicture.asset(
                                              AssetsImages.avatarMale),
                                      fit: BoxFit.fill,
                                    ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            myStories.first.author!.name!.length > 11
                                ? myStories.first.author!.name!.replaceRange(11,
                                    myStories.first.author!.name!.length, '')
                                : myStories.first.author!.name!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        } else if (state is StoriesFeedIsLoadedSuccessfullyState) {
          getStoriesFeedResponse = state.getStoriesFeedResponse;
          if (getStoriesFeedResponse.userStoryData != null && stories.isEmpty) {
            stories.addAll(getStoriesFeedResponse.userStoryData!);
          }
          return SizedBox(
            height: 130,
            child: Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: stories.length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => StoriesViewScreen(
                                        userStories:
                                            stories[index].stories ?? [],
                                        storyBackgroundColor:
                                            theme.colorScheme.primary,
                                      )));
                        },
                        child: SizedBox(
                          width: 94,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              //story image
                              Container(
                                width: 84,
                                height: 84,
                                padding: const EdgeInsets.all(1),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: theme.colorScheme.primary,
                                      width: 2),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(42),
                                  child: stories[index].avatar == null
                                      ? SvgPicture.asset(
                                          AssetsImages.avatarMale)
                                      : CachedNetworkImage(
                                          imageUrl: stories[index].avatar!,
                                          placeholder: (context, url) =>
                                              SvgPicture.asset(
                                                  AssetsImages.avatarMale),
                                          fit: BoxFit.fill,
                                        ),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                stories[index].name!.length > 11
                                    ? stories[index].name!.replaceRange(
                                        11, stories[index].name!.length, '')
                                    : stories[index].name!,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }

  void storiesListenerHandler(BuildContext context, StoriesStates state) {
    final locale = getL10n(context);
    if (state is StoriesFailure) {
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
