import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/main_features/presentation/views/audio_view/social_media_text_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';

class TestAudioRecorderAndPlayer extends StatefulWidget {
  const TestAudioRecorderAndPlayer({Key? key}) : super(key: key);
  @override
  State<TestAudioRecorderAndPlayer> createState() =>
      _TestAudioRecorderAndPlayerState();
}

class _TestAudioRecorderAndPlayerState
    extends State<TestAudioRecorderAndPlayer> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

// Adjust the ist view scroll animation
  void listViewScrollHandler() {
    // Move the scroll position to the bottom
    // scrollController.animateTo(
    //   0,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeInOut,
    // );
    if (chat.isNotEmpty) {
      scrollController.jumpTo(
        scrollController.position.maxScrollExtent,
      );
    }
  }

// TODO : [This is a FAKE data] adjust it to take it from API,
  List<MessageModelClass> chat = [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBarCustom(
        title: "Test Chat",
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            onPressed: () {
              // TODO : Audio call
            },
            icon: Icon(
              Icons.call,
              color: theme.colorScheme.onPrimary,
              size: size.width * 0.08,
            ),
          ),
          IconButton(
            onPressed: () {
              // TODO : Video call
            },
            icon: Icon(
              Icons.video_camera_front_outlined,
              color: theme.colorScheme.onPrimary,
              size: size.width * 0.08,
            ),
          ),
        ],
      ),
      body: ViewBody(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  FocusScope.of(context).unfocus(); // <-- Hide virtual keyboard
                },
                child: (chat.isEmpty)
                    ? Center(
                        child: Text(
                          "No chat yet, Start chatting....",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displaySmall,
                        ),
                      )
                    : Align(
                        alignment: Alignment.topCenter,
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: chat.length,
                          itemBuilder: (context, index) {
                            // chat = chat.reversed.toList();
                            if (chat[index].messagesType ==
                                MessagesType.audio) {
                              return SizedBox(
                                width: size.width * 0.6,
                                child: VoiceMessageView(
                                  circlesColor: theme.colorScheme.secondary,
                                  backgroundColor: theme.colorScheme.secondary
                                      .withOpacity(0.2),
                                  activeSliderColor: theme.colorScheme.primary,
                                  notActiveSliderColor: theme
                                      .colorScheme.secondary
                                      .withOpacity(0.4),
                                  circlesTextStyle:
                                      theme.textTheme.titleMedium!.copyWith(
                                    color: theme.colorScheme.inverseSurface,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  controller: VoiceController(
                                    audioSrc: chat[index]
                                        .recordFileData!
                                        .recordFile
                                        .path,
                                    maxDuration: Duration(
                                      seconds: chat[index]
                                          .recordFileData!
                                          .durationInSec,
                                    ),
                                    isFile: chat[index].isMyMessage,
                                    onComplete: () {},
                                    onPause: () {},
                                    onPlaying: () {},
                                    onError: (err) {},
                                  ),
                                ),
                              );
                            }
                            if (chat[index].messagesType == MessagesType.text) {
                              return Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: theme.colorScheme.shadow),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                  horizontal: 4,
                                ),
                                margin: const EdgeInsetsDirectional.all(5),
                                child: Text(
                                  chat[index].textMessageData!.message,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              );
                            }
                            return null;
                          },
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 20),
            SocialMediaTextField(
              sendTextMessage: (textMessage) {
                log("Text Message : $textMessage");
                listViewScrollHandler();
                setState(
                  () => chat.add(
                    MessageModelClass(
                      messagesType: MessagesType.text,
                      isMyMessage: true,
                      textMessageData:
                          TextMessageModelClass(message: textMessage),
                    ),
                  ),
                );
              },
              sendRecordMessage: (soundFile, timeInSec) {
                log("Text record duration : $timeInSec");
                listViewScrollHandler();
                setState(
                  () => chat.add(
                    MessageModelClass(
                      messagesType: MessagesType.audio,
                      isMyMessage: true,
                      recordFileData: RecordFileModelClass(
                          recordFile: soundFile, durationInSec: timeInSec),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

//! This is a temp fake model classes for testing text, audio, and file messages.
enum MessagesType { text, audio, file }

class MessageModelClass {
  final MessagesType messagesType;
  final bool isMyMessage;
  final RecordFileModelClass? recordFileData;
  final TextMessageModelClass? textMessageData;

  MessageModelClass(
      {required this.messagesType,
      required this.isMyMessage,
      this.recordFileData,
      this.textMessageData});
}

class RecordFileModelClass {
  final File recordFile;
  final int durationInSec;

  RecordFileModelClass({
    required this.recordFile,
    required this.durationInSec,
  });
}

class TextMessageModelClass {
  final String message;

  TextMessageModelClass({required this.message});
}
