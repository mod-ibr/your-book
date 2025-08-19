import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:story_view/story_view.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';
import 'package:yourbook/core/utils/functions/date_time_formatter.dart';
import 'package:yourbook/features/stories/data/models/StoryModel.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import 'package:yourbook/features/stories/presentation/widgets/story_audio_item.dart';

class StoriesViewScreen extends StatefulWidget {
  const StoriesViewScreen(
      {Key? key, required this.userStories, required this.storyBackgroundColor})
      : super(key: key);
  final List<StoryModel> userStories;
  final Color storyBackgroundColor;

  @override
  State<StoriesViewScreen> createState() => _StoriesViewScreenState();
}

class _StoriesViewScreenState extends State<StoriesViewScreen> {
  final StoryController controller = StoryController();
  int currentStoryIndex = 0;

  List<StoryItem> stories = [];

  markStoryAsViewed({required String storyId}) {
    getStoriesCubit(context).markStoryAsViewed(storyId: storyId);
  }

  initStories() {
    for (var element in widget.userStories) {
      if (element.media != null && element.media!.isNotEmpty) {
        for (var item in element.media!) {
          if (item.type == StoryMediaType.images.name) {
            stories.add(StoryItem.pageImage(
                url: item.originalUrl ?? '',
                controller: controller,
                caption: element.content == null
                    ? null
                    : Text(
                        element.content!,
                      )));
          } else if (item.type == StoryMediaType.videos.name) {
            stories.add(StoryItem.pageVideo(item.originalUrl ?? '',
                controller: controller,
                caption: element.content == null
                    ? null
                    : Text(
                        element.content!,
                      )));
          } else if (item.type == StoryMediaType.audios.name) {
            VoiceController voiceController = VoiceController(
              audioSrc: item.originalUrl!,
              maxDuration: const Duration(
                seconds: 4,
              ),
              onComplete: () {},
              onPause: () {},
              onPlaying: () {},
              onError: (err) {},
              isFile: false,
            );
            stories.add(
              StoryItem(
                StoryAudioItem(
                  voiceController: voiceController,
                ),
                duration: Duration(
                    seconds: (voiceController.maxDuration.inSeconds > 20)
                        ? (voiceController.maxDuration.inSeconds + 10)
                        : (voiceController.maxDuration.inSeconds + 5)),
              ),
            );
          }
        }
      } else {
        stories.add(StoryItem.text(
          title: element.content!,
          backgroundColor: element.contentBackground == null ||
                  element.contentBackground == '#null'
              ? widget.storyBackgroundColor
              : Color(int.parse(
                  element.contentBackground!.replaceAll("#", "0x"),
                )),
        ));
      }
    }
  }

  @override
  void initState() {
    getStoriesCubit(context).getMyStories();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    initStories();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      body: Stack(
        children: [
          StoryView(
            controller: controller,
            onComplete: () {
              Navigator.pop(context);
            },
            onVerticalSwipeComplete: (direction) {
              if (direction == Direction.down) {
                Navigator.pop(context);
              }
            },
            onStoryShow: (story, index) {
              if (story.view is StoryAudioItem) {
                StoryAudioItem storyAudioItem = story.view as StoryAudioItem;
                storyAudioItem.voiceController.play();
              }
              Future.delayed(const Duration(seconds: 0), () {
                markStoryAsViewed(
                    storyId: widget.userStories[index].id!.toString());
                setState(() {
                  currentStoryIndex = index;
                });
              });
            },
            storyItems: stories,
            inline: true,
          ),
          // user data record
          Container(
            margin: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 30,
                left: 20,
                right: 20),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: theme.colorScheme.onTertiary.withOpacity(.2),
                borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: widget.userStories.first.author!.avatar == null
                        ? SvgPicture.asset(AssetsImages.avatarMale)
                        : CachedNetworkImage(
                            imageUrl: widget.userStories.first.author!.avatar!,
                            placeholder: (context, url) =>
                                SvgPicture.asset(AssetsImages.avatarMale),
                            fit: BoxFit.fill,
                          ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.userStories.first.author!.name ?? '',
                      style: theme.textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.background,
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      getDifferenceInTime(
                          widget.userStories[currentStoryIndex].createdAt!,
                          context),
                      style: theme.textTheme.titleSmall!.copyWith(
                        color: theme.colorScheme.background,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Gap(10),
                                  const PopUpBar(),
                                  const Gap(15),
                                  ElevatedBtn(
                                      backgroundColor: theme.colorScheme.error,
                                      title: locale.delete + locale.story,
                                      onTap: () {
                                        context
                                            .read<StoriesCubit>()
                                            .deleteStory(
                                                storyId: widget
                                                    .userStories[
                                                        currentStoryIndex]
                                                    .id!
                                                    .toString())
                                            .then((value) {
                                          Navigator.pop(context);
                                        });
                                      }),
                                  const Gap(15),
                                ]));
                      },
                    );
                  },
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: Colors.white.withOpacity(.3)),
                    child: Icon(
                      Icons.more_vert,
                      size: 15,
                      color: theme.colorScheme.background,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // views
          if ((widget.userStories[currentStoryIndex].content == null) &&
              widget.userStories[currentStoryIndex].views!.isEmpty)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: EdgeInsets.only(
                    bottom: MediaQuery.of(context).padding.bottom + 30),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onTertiary.withOpacity(.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.remove_red_eye,
                      color: theme.colorScheme.background,
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Text(
                      widget.userStories[currentStoryIndex].views!.length
                          .toString(),
                      style: theme.textTheme.titleSmall!.copyWith(
                          color: theme.colorScheme.background,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }
}
