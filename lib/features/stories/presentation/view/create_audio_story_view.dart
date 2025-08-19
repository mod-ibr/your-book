import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/empty_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_states.dart';
import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/attach_audio_post.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/presentation/widgets/story_privacy.dart';

class CreateAudioStoryView extends StatefulWidget {
  const CreateAudioStoryView({super.key});

  @override
  State<CreateAudioStoryView> createState() => _CreateAudioStoryViewState();
}

class _CreateAudioStoryViewState extends State<CreateAudioStoryView> {
  late StoriesCubit storiesCubit;
  File? recordFile;

  @override
  void initState() {
    super.initState();
    storiesCubit = getStoriesCubit(context);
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
            child: recordFile != null
                ? // Recorded files
                Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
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
                                        audioSrc: recordFile!.path,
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
                                    recordFile = null;
                                  });
                                },
                                icon: const Icon(
                                  Icons.close,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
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
                    ),
                  )
                : EmptyWidget(
                    label: locale.addRecordStory,
                    icon: Icon(Icons.mic_none_outlined,
                        color: theme.colorScheme.surface,
                        size: size.width * 0.4),
                    onTap: attachAudio,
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

  void attachAudio() {
    showBottomSheetCustom(
      context: context,
      child: AttachAudioPost(
        sendRecordMessage: (recordFile) {
          setState(() {
            this.recordFile = recordFile;
          });
        },
      ),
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
        audios: recordFile != null ? [recordFile!] : null,
      ),
    );
  }
}
