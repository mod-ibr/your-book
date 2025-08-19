import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_media_recorder/audio_encoder_type.dart';
import 'package:social_media_recorder/screen/social_media_recorder.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/features/comments_reactions/data/model/create_comment_request.dart';
import 'package:yourbook/features/comments_reactions/data/model/reply_comment_request.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_state.dart';

class AddCommentWidget extends StatefulWidget {
  const AddCommentWidget({Key? key, required this.postId, this.commentId}) : super(key: key);
  final String postId;
  final String? commentId;

  @override
  State<AddCommentWidget> createState() => _AddCommentWidgetState();
}

class _AddCommentWidgetState extends State<AddCommentWidget> {
  bool isRecording = false;
  File? recordFile;
  ImagePicker imagePicker = ImagePicker();
  List<XFile> images = [];
  final TextEditingController textEditingController = TextEditingController();

  pickImages(AppLocalizations locale) async {
    await imagePicker.pickMultiImage().then((value) {
      // if(value.any((element) => !element.path.endsWith('gif'))){
      //   showAwesomeDialog(
      //     context,
      //     title: locale.error,
      //     content: locale.only_gif_is_acceptable,
      //     dialogType: DialogType.error,
      //   );
      //   return ;
      // }
      if (value.length > 2) {
        showAwesomeDialog(
          context,
          title: "",
          content: locale.two_images_are_allowed,
          dialogType: DialogType.warning,
        );
        setState(() {
          images = value.sublist(0, 2);
        });
      } else {
        setState(() {
          images = value;
        });
      }
    });
  }

  createComment(AppLocalizations locale) {
    if (textEditingController.text.isEmpty) {
      showAwesomeDialog(
        context,
        title: locale.error,
        content: locale.must_write_comment,
        dialogType: DialogType.error,
      );
      return;
    }

    if(widget.commentId != null){
      Map<String, dynamic> data = {
        "reply": textEditingController.text,
        "images": images,
        "audios": recordFile == null ? null : [recordFile!],
      };
      getCommentsReactionsCubit(context)
          .replyComment(replyCommentRequestModel: ReplyCommentRequestModel.fromJson(data), postId: widget.postId
          , commentId: widget.commentId!).then((value) {
        setState(() {
          recordFile = null;
          images.clear();
          textEditingController.clear();
        });
      });
    }else{
      Map<String, dynamic> data = {
        "comment": textEditingController.text,
        "images": images,
        "audios": recordFile == null ? null : [recordFile!],
      };
      getCommentsReactionsCubit(context)
          .createComment(
        createCommentRequestModel: CreateCommentRequestModel.fromJson(data),
        postId: widget.postId,
      ).then((value) {
        setState(() {
          recordFile = null;
          images.clear();
          textEditingController.clear();
        });
      });
    }
   
  }

  @override
  void dispose() {
    textEditingController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        // selected images view
        SizedBox(
          height: images.isEmpty ? 10 : 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: images.length,
            itemBuilder: (context, index) => Stack(
              children: [
                // image
                Container(
                  height: 90,
                  width: 80,
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.file(
                      File(images[index].path),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // remove icon
                Positioned.fill(
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            images.remove(images[index]);
                          });
                        },
                        child: Icon(
                          Icons.close,
                          color: Theme.of(context).colorScheme.background,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // record view
        if (recordFile != null)
          Row(
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Container(
                  width: MediaQuery.of(context).size.width * .6,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: FittedBox(
                    child: VoiceMessageView(
                      innerPadding: 10,
                      circlesColor: theme.colorScheme.secondary,
                      backgroundColor: theme.colorScheme.secondary.withOpacity(.25),
                      activeSliderColor: theme.colorScheme.primary,
                      notActiveSliderColor: theme.colorScheme.secondary.withOpacity(0.25),
                      circlesTextStyle: theme.textTheme.titleMedium!.copyWith(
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
        // add comment field
        Row(
          children: [
            // text field
            if (!isRecording)
              Expanded(
                child: Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: Theme.of(context).colorScheme.onTertiary.withOpacity(.1), borderRadius: BorderRadius.circular(25)),
                  child: TextField(
                    controller: textEditingController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      suffixIcon: InkWell(
                        onTap: () {
                          pickImages(locale);
                        },
                        child: const Icon(Icons.attach_file),
                      ),
                      hintText: locale.type_comment,
                      hintStyle: theme.textTheme.bodyLarge!.copyWith(
                        fontSize: 14,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(.6),
                      ),
                    ),
                  ),
                ),
              ),
            // recording icon
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                alignment: AlignmentDirectional.centerEnd,
                child: SizedBox(
                  height: 46,
                  width: isRecording ? MediaQuery.of(context).size.width * .7 : 30,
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
                      recordIconWhenLockBackGroundColor: theme.colorScheme.primary,
                      radius: BorderRadius.circular(46),
                      encode: AudioEncoderType.AAC,
                    ),
                  ),
                ),
              ),
            ),
            // send icon
            BlocBuilder<CommentsReactionsCubit, CommentsReactionsState>(builder: (context, state) {
              if (state is CreatingCommentState || (state is ReplyingCommentState && widget.commentId != null)) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return IconButton(
                  onPressed: () {
                    createComment(locale);
                  },
                  icon: Icon(
                    Icons.send,
                    color: theme.colorScheme.primary,
                  ));
            })
          ],
        ),
      ],
    );
  }
}
