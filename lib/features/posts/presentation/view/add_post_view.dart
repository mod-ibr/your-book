import 'dart:developer';
import 'dart:io';

import 'package:any_link_preview/any_link_preview.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_viewer_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/selected_media_card.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/extensions/theme_extenstion.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/posts/data/model/request_create_post/request_create_post.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/attach_audio_post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/attach_link_post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/tag_books.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/tag_friends.dart';
import 'package:yourbook/features/stories/presentation/widgets/story_privacy.dart';

class AddPostView extends StatefulWidget {
  const AddPostView({super.key});

  @override
  State<AddPostView> createState() => _AddPostViewState();
}

class _AddPostViewState extends State<AddPostView> {
  TextEditingController postController = TextEditingController();
  late PostsCubit postsCubit;
  late final MediaPickerHandler mediaPickerHandler;
  List<HLPickerItem> selectedMedia = [];
  bool showColors = false;

  @override
  void initState() {
    postsCubit = getPostsCubit(context)..clearPostData();

    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler(
      maxSelectedAssets: 6,
      isCroppingEnabled: false,
      mediaType: MediaType.all,
    );
    super.initState();
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    postController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    return BlocConsumer<PostsCubit, PostState>(
      listener: postsListenerHandler,
      builder: (context, state) {
        if (state is PostLoading) {
          return const LoadingWidget();
        }
        return Scaffold(
          appBar: AppBarCustom(
            title: locale.addPost,
            centerTitle: true,
            automaticallyImplyLeading: true,
          ),
          body: ViewBody(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post Content and Icon buttons
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: theme.colorScheme.onTertiary.withOpacity(.5)),
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: postsCubit.selectedColor,
                          ),
                          child: TextField(
                            controller: postController,
                            onChanged: (val) {},
                            textAlign:
                                showColors ? TextAlign.center : TextAlign.start,
                            maxLines: 8,
                            decoration: InputDecoration(
                              hintText: locale.writeTextHere,
                              hintStyle: theme.textTheme.bodyLarge,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        const Gap(10),

                        // colors content ------------------------
                        showColors
                            ? SizedBox(
                                height: 42,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 10,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            postsCubit.selectedColor =
                                                textPostColors[index];
                                          });
                                        },
                                        child: CircleAvatar(
                                          radius: 21,
                                          backgroundColor: index == 0
                                              ? textPostColors[0]
                                              : postsCubit.selectedColor ==
                                                      textPostColors[index]
                                                  ? theme.colorScheme.secondary
                                                  : textPostColors[0],
                                          child: index == 0
                                              ? Icon(
                                                  size: 40,
                                                  color: theme
                                                      .colorScheme.onSurface
                                                      .withOpacity(.6),
                                                  Icons.not_interested_rounded)
                                              : CircleAvatar(
                                                  radius: 17,
                                                  backgroundColor:
                                                      textPostColors[index],
                                                ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              )
                            : const SizedBox(),
                        // tagd friends content ------------------------
                        if (postsCubit.taggedBooks.isNotEmpty)
                          SizedBox(
                            height: 42,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: postsCubit.taggedBooks.length,
                              itemBuilder: (BuildContext context, int index) {
                                var book = postsCubit.taggedBooks;
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        postsCubit.selectedColor =
                                            textPostColors[index];
                                      });
                                    },
                                    child: RawChip(
                                        onDeleted: () {
                                          book.remove(book.elementAt(index));
                                          setState(() {});
                                        },
                                        deleteIcon: Icon(
                                          Icons.close,
                                          color: theme.colorScheme.primary,
                                        ),
                                        label: Text(
                                            book.elementAt(index).title ?? '')),
                                  ),
                                );
                              },
                            ),
                          ),
                        // tagd friends content ------------------------
                        if (postsCubit.taggedFriends.isNotEmpty)
                          SizedBox(
                            height: 42,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: postsCubit.taggedFriends.length,
                              itemBuilder: (BuildContext context, int index) {
                                var friend = postsCubit.taggedFriends;
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        postsCubit.selectedColor =
                                            textPostColors[index];
                                      });
                                    },
                                    child: RawChip(
                                      onDeleted: () {
                                        friend.remove(friend.elementAt(index));
                                        setState(() {});
                                      },
                                      deleteIcon: Icon(
                                        Icons.close,
                                        color: theme.colorScheme.primary,
                                      ),
                                      label: Text(
                                          friend.elementAt(index).name ?? ''),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                        // post actions -------------------------
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: _pickMedia,
                                icon: SvgPicture.asset(AssetsIcons.image),
                              ),

                              IconButton(
                                onPressed: attachLink,
                                icon: SvgPicture.asset(AssetsIcons.link),
                                splashColor: theme.colorScheme.primary,
                              ),
                              IconButton(
                                onPressed: attachAudio,
                                icon: SvgPicture.asset(AssetsIcons.audio),
                                splashColor: theme.colorScheme.primary,
                              ),
                              IconButton(
                                onPressed: tagFriends,
                                icon: SvgPicture.asset(
                                  AssetsIcons.addFriend,
                                  colorFilter: ColorFilter.mode(
                                      theme.colorScheme.secondary,
                                      BlendMode.srcIn),
                                ),
                                splashColor: theme.colorScheme.primary,
                              ),
                              IconButton(
                                onPressed: tagBooks,
                                icon: SvgPicture.asset(
                                  AssetsIcons.book,
                                  colorFilter: ColorFilter.mode(
                                      theme.colorScheme.secondary,
                                      BlendMode.srcIn),
                                ),
                                splashColor: theme.colorScheme.primary,
                              ),
                              const Gap(15),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    showColors = !showColors;
                                  });
                                },
                                icon: Icon(
                                  Icons.palette,
                                  color: theme.colorScheme.secondary,
                                ),
                                splashColor: theme.colorScheme.primary,
                              ),
                              // const Gap(15),

                              // const Gap(15),
                              // SvgPicture.asset(AssetsIcons.document),
                              // const Gap(15),
                              // SvgPicture.asset(AssetsIcons.chart),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  const Gap(15),
                  // Post now and Clear Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedBtn(
                        width: 100,
                        borderColor: theme.colorScheme.secondary,
                        isFilled: false,
                        title: locale.clear.toUpperCase(),
                        onTap: () {
                          setState(() {
                            postController.clear();
                            postsCubit.clearPostData();
                          });
                        },
                      ),
                      const Gap(10),
                      ElevatedBtn(
                        width: 100,
                        backgroundColor: theme.colorScheme.primary,
                        title: locale.postNow.toUpperCase(),
                        onTap: showStoryPrivacy,
                      )
                    ],
                  ),
                  const Gap(15),
                  // For selected Media Previewer
                  if (selectedMedia.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.yourMemory,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.primary),
                        ),
                        const Gap(10),
                        SizedBox(
                          height: size.width * 0.3,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            itemCount: selectedMedia.length,
                            itemBuilder: (context, index) {
                              File? imageFile =
                                  MediaPickerHandler.getMediaImage(
                                      media: selectedMedia[index]);
                              final bool isVideoFile =
                                  MediaPickerHandler.isVideo(
                                      media: selectedMedia[index]);
                              return SizedBox(
                                height: size.width * 0.3,
                                width: size.width * 0.3,
                                child: InkWell(
                                  onTap: () => openMultiMediaViewer(
                                    context: context,
                                    index: index,
                                    mediaList: selectedMedia,
                                  ),
                                  child: SelectedMediaCard(
                                      deleteMedia: () => setState(
                                          () => selectedMedia.removeAt(index)),
                                      placeholderImage: imageFile!,
                                      mediaFile:
                                          File(selectedMedia[index].path),
                                      isVideo: isVideoFile,
                                      index: index),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  const Gap(15),
                  // For Attached Audio
                  if (postsCubit.recordFile != null)
                    // Recorded files
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.attachedRecord,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.primary),
                        ),
                        SizedBox(
                          height: size.height * 0.1,
                          child: Row(
                            children: [
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width * .7,
                                  child: FittedBox(
                                    child: VoiceMessageView(
                                      innerPadding: 10,
                                      circlesColor: theme.colorScheme.secondary,
                                      backgroundColor: theme
                                          .colorScheme.secondary
                                          .withOpacity(.25),
                                      activeSliderColor:
                                          theme.colorScheme.primary,
                                      notActiveSliderColor: theme
                                          .colorScheme.secondary
                                          .withOpacity(0.25),
                                      circlesTextStyle:
                                          theme.textTheme.titleMedium!.copyWith(
                                        color: theme.colorScheme.inverseSurface,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      controller: VoiceController(
                                        audioSrc: postsCubit.recordFile!.path,
                                        maxDuration: const Duration(
                                          seconds: 4,
                                        ),
                                        onComplete: () {},
                                        onPause: () {},
                                        onPlaying: () {},
                                        onError: (err) {},
                                        isFile: true,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // cancel icon
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    postsCubit.recordFile!.delete();
                                    postsCubit.recordFile = null;
                                  });
                                },
                                icon: const Icon(
                                  Icons.close,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                  const Gap(15),
                  // For Attached Link previewer
                  if (postsCubit.shareLink != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.attachedLink,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(color: theme.colorScheme.primary),
                        ),
                        const Gap(10),
                        AnyLinkPreview(
                          link: postsCubit.shareLink!,
                          displayDirection: UIDirection.uiDirectionHorizontal,
                          showMultimedia: true,
                          bodyMaxLines: 5,
                          bodyTextOverflow: TextOverflow.ellipsis,
                          titleStyle: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          bodyStyle:
                              const TextStyle(color: Colors.grey, fontSize: 12),
                          errorBody: locale.error,
                          errorTitle: locale.error,
                          errorWidget: Container(
                            color: Colors.grey[300],
                            child: Text(locale.invalidLink),
                          ),
                          errorImage: "https://google.com/",
                          cache: const Duration(hours: 1),
                          backgroundColor: Colors.grey[300],
                          borderRadius: 12,
                          removeElevation: false,
                          boxShadow: const [
                            BoxShadow(blurRadius: 3, color: Colors.grey)
                          ],
                          // onTap: () {}, // This disables tap event
                        ),
                      ],
                    )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void postsListenerHandler(BuildContext context, PostState state) {
    final locale = getL10n(context);

    if (state is CreatePostSuccess) {
      Navigator.pop(context);
    } else if (state is PostsFailure) {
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

  Future _pickMedia() async {
    mediaPickerHandler
        .openPicker(context: context, oldSelectedImages: selectedMedia)
        .then(
      (value) {
        if (value != null) {
          openSelectedMediaViewer(
            context: context,
            mediaList: value,
            mediaPickerHandler: mediaPickerHandler,
            onSubmit: (selectedMedia) {
              this.selectedMedia.addAll(selectedMedia);
              // separate the videos from the images

              for (var element in selectedMedia) {
                if (MediaPickerHandler.isVideo(media: element)) {
                  postsCubit.videos.add(File(element.path));
                } else {
                  postsCubit.images.add(File(element.path));
                }
              }
              log("Images length : ${postsCubit.images.length}");
              log("videos length : ${postsCubit.videos.length}");
              setState(() {});
            },
          );
        }
      },
    );
  }

  void attachLink() {
    showBottomSheetCustom(
      context: context,
      child: const AttachLinkPost(),
    );
  }

  void attachAudio() {
    showBottomSheetCustom(
      context: context,
      child: AttachAudioPost(
        sendRecordMessage: (recordFile) => postsCubit.attachAudio(recordFile),
      ),
    );
  }

  void tagFriends() {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    showModalBottomSheet(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      backgroundColor: theme.colorScheme.onPrimary,
      isDismissible: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (builder) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: size.width * 0.04,
              right: size.width * 0.04),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(80),
                    border:
                        Border.all(color: theme.colorScheme.primary, width: 2),
                  ),
                  width: MediaQuery.sizeOf(context).width * 0.3,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.sizeOf(context).width * 0.1),
                child: const TagFriendsPost(),
              ),
            ],
          ),
        );
      },
    );
  }

  void tagBooks() {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    showModalBottomSheet(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      backgroundColor: context.theme.colorScheme.onPrimary,
      isDismissible: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      context: context,
      builder: (builder) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              left: size.width * 0.04,
              right: size.width * 0.04),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(80),
                    border:
                        Border.all(color: theme.colorScheme.primary, width: 2),
                  ),
                  width: MediaQuery.sizeOf(context).width * 0.3,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.sizeOf(context).width * 0.1),
                child: const TagBooksPost(),
              ),
            ],
          ),
        );
      },
    );
  }

  void showStoryPrivacy() {
    showBottomSheetCustom(
      context: context,
      child: StoryPrivacy(
        onDone: (privacy) {
          Navigator.pop(context);
          postNow(privacy: privacy);
        },
      ),
    );
  }

  void postNow({required PrivacyGroupValue privacy}) {
    final locale = getL10n(context);

    if (postController.text.isEmpty) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseAddPostContent,
        dialogType: DialogType.warning,
        btnOkOnPress: () {},
      );
      return;
    } else {
      RequestCreatePost requestCreatePost = RequestCreatePost(
          content: postController.text,
          privacy: privacy,
          contentBackground:
              '#${postsCubit.selectedColor?.value.toRadixString(16).padLeft(8, '0')}',
          showInFeed:
              postsCubit.showInFeed ?? true, // TODO : Adjust Post  Show In Feed
          moodId: postsCubit.moodId, // TODO : Adjust Post  Mood
          taggedBooks: postsCubit.taggedBooks.map((e) => e.id!).toList(),
          images: postsCubit.images,
          videos: postsCubit.videos,
          audios: postsCubit.recordFile,
          taggedFriends: postsCubit.taggedFriends.map((e) => e.id!).toList());
      postsCubit.createPost(requestCreatePost: requestCreatePost);
    }
  }
}
