import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_recorder/audio_encoder_type.dart';
import 'package:social_media_recorder/screen/social_media_recorder.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import '../../../../../../core/localization/l10n.dart';

class AttachAudioPost extends StatefulWidget {
  final void Function(File recordFile) sendRecordMessage;
  const AttachAudioPost({super.key, required this.sendRecordMessage});

  @override
  State<AttachAudioPost> createState() => _AttachAudioPostState();
}

class _AttachAudioPostState extends State<AttachAudioPost> {
  late PostsCubit postsCubit;

  bool isRecording = false;
  File? recordFile;

  @override
  void initState() {
    postsCubit = getPostsCubit(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return BlocBuilder<PostsCubit, PostState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Attach Audio
            Text(
              locale.attachRecord,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),

            if (recordFile != null) const SizedBox(height: 20),
            // Recorded files
            if (recordFile != null)
              SizedBox(
                height: size.height * 0.1,
                child: Row(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Container(
                        width: MediaQuery.of(context).size.width * .7,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: FittedBox(
                          child: VoiceMessageView(
                            innerPadding: 10,
                            circlesColor: theme.colorScheme.secondary,
                            backgroundColor:
                                theme.colorScheme.secondary.withOpacity(.25),
                            activeSliderColor: theme.colorScheme.primary,
                            notActiveSliderColor:
                                theme.colorScheme.secondary.withOpacity(0.25),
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
                          recordFile?.delete();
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
            if (recordFile != null) const SizedBox(height: 20),
            // recording icon
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                alignment: AlignmentDirectional.centerEnd,
                child: SizedBox(
                  height: 46,
                  width: double.infinity,
                  child: FittedBox(
                    child: SocialMediaRecorder(
                      startRecording: () {
                        setState(() {
                          isRecording = !isRecording;
                        });
                      },
                      stopRecording: (time) {
                        setState(() {
                          isRecording = false;
                        });
                      },
                      sendRequestFunction: (soundFile, time) {
                        setState(() {
                          isRecording = false;
                          recordFile = soundFile;
                        });
                      },
                      backGroundColor: theme.colorScheme.primary,
                      counterBackGroundColor: theme.colorScheme.shadow,
                      cancelTextBackGroundColor: theme.colorScheme.shadow,
                      recordIconBackGroundColor: theme.colorScheme.secondary,
                      maxRecordTimeInSecond: 30,
                      cancelText: locale.cancel,
                      slideToCancelText: locale.slideToCancel,
                      cancelTextStyle: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                      initRecordPackageWidth: 46,
                      // fullRecordPackageHeight: 46,
                      recordIcon: Icon(
                        Icons.mic,
                        color: theme.colorScheme.background,
                      ),
                      recordIconWhenLockBackGroundColor:
                          theme.colorScheme.primary,
                      radius: BorderRadius.circular(46),
                      encode: AudioEncoderType.AAC,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Controllers Buttons
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.04),
                    child: ElevatedBtn(
                      title: locale.done,
                      onTap: () => attachAudio(context),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.04),
                    child: ElevatedBtn(
                      title: locale.cancel,
                      isFilled: false,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void attachAudio(context) {
    if (recordFile != null) widget.sendRecordMessage(recordFile!);
    Navigator.pop(context);
  }
}
