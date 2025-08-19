import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_viewer_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/selected_media_card.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/empty_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_states.dart';
import 'package:yourbook/features/stories/presentation/widgets/story_privacy.dart';

class CreateMediaStoryView extends StatefulWidget {
  const CreateMediaStoryView({super.key});

  @override
  State<CreateMediaStoryView> createState() => _CreateMediaStoryViewState();
}

class _CreateMediaStoryViewState extends State<CreateMediaStoryView> {
  late StoriesCubit storiesCubit;

  late final MediaPickerHandler mediaPickerHandler;
  HLPickerItem? selectedMedia;
  MediaSort? mediaSort;

  @override
  void initState() {
    super.initState();
    storiesCubit = getStoriesCubit(context);

    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler(
      maxSelectedAssets: 1,
      isCroppingEnabled: true,
      mediaType: MediaType.all,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);

    return BlocConsumer<StoriesCubit, StoriesStates>(
      listener: _handleStoryStatesListener,
      builder: (context, state) {
        if (state is StoriesLoading) {
          return const LoadingWidget();
        }
        return Scaffold(
          appBar: AppBarCustom(
            title: locale.addStory,
            centerTitle: true,
            automaticallyImplyLeading: true,
          ),
          body: ViewBody(
            applyPadding: false,
            child: selectedMedia != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: size.height * 0.6,
                        // width: size.width * 0.8,
                        child: InkWell(
                          onTap: () => openSingleMediaViewer(
                            context: context,
                            imageFile: File(selectedMedia!.path),
                            mediaSort: mediaSort!,
                          ),
                          child: SelectedMediaCard(
                            deleteMedia: () => setState(() {
                              selectedMedia = null;
                              mediaSort = null;
                            }),
                            placeholderImage: MediaPickerHandler.getMediaImage(
                                media: selectedMedia!)!,
                            mediaFile: File(selectedMedia!.path),
                            isVideo: mediaSort == MediaSort.video,
                            index: 0,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 20),
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: ElevatedBtn(
                            width: 100,
                            title: locale.done,
                            onTap: showStoryPrivacy,
                          ),
                        ),
                      ),
                    ],
                  )
                : EmptyWidget(
                    label: locale.addMediaStory,
                    icon: Icon(Icons.image_outlined,
                        color: theme.colorScheme.surface,
                        size: size.width * 0.4),
                    onTap: () => addMemory(context),
                    onTapText: locale.addStory,
                  ),
          ),
        );
      },
    );
  }

  void _handleStoryStatesListener(BuildContext context, StoriesStates state) {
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
    } else if (state is StoryIsCreatedSuccessfullyState) {
      Navigator.pushReplacementNamed(context, kMainView);
    }
  }

  void addMemory(context) {
    mediaPickerHandler.openPicker(context: context).then(
      (value) {
        if (value != null) {
          openSelectedMediaViewer(
            context: context,
            mediaList: value,
            mediaPickerHandler: mediaPickerHandler,
            onSubmit: (selectedMedia) {
              setState(() {
                this.selectedMedia = selectedMedia[0];
                mediaSort = MediaPickerHandler.isVideo(media: selectedMedia[0])
                    ? MediaSort.video
                    : MediaSort.image;
              });
            },
          );
        }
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

  Future<void> postNow({
    required PrivacyGroupValue privacy,
  }) async {
    storiesCubit.createStory(
      createStoryRequestModel: CreateStoryRequestModel(
        content: privacy.name,
        privacy: privacy.name,
        videos:
            mediaSort == MediaSort.video ? [File(selectedMedia!.path)] : null,
        images:
            mediaSort == MediaSort.image ? [File(selectedMedia!.path)] : null,
      ),
    );
  }
}
