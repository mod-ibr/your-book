import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:social_media_recorder/audio_encoder_type.dart';
import 'package:social_media_recorder/screen/social_media_recorder.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/add_media_pop_up.dart';

class SocialMediaTextField extends StatefulWidget {
  final void Function(File soundFile, int timeInSec) sendRecordMessage;
  final void Function(String txtMessage) sendTextMessage;
  final EdgeInsetsGeometry? padding;
  final double? leadingIconRadius;
  final double? borderRadius;

  const SocialMediaTextField({
    super.key,
    required this.sendRecordMessage,
    required this.sendTextMessage,
    this.leadingIconRadius,
    this.borderRadius,
    this.padding,
  });

  @override
  State<SocialMediaTextField> createState() => _SocialMediaTextFieldState();
}

class _SocialMediaTextFieldState extends State<SocialMediaTextField> {
  TextEditingController textMessageController = TextEditingController();
  FocusNode textMessageFocusNode = FocusNode();
  bool isTextFieldHasFocus = false;
  TextDirection textDirection = TextDirection.ltr;

  @override
  void initState() {
    super.initState();
    // Adding listener to listen on the textFiled controller
    textMessageController.addListener(_changeTextDirectionality);

    // Adding listener to listen on the textFiled focus
    textMessageFocusNode.addListener(_onFocusChange);
  }

  // Change the add and record buttons based on the textField focus
  void _onFocusChange() {
    setState(() {
      isTextFieldHasFocus = textMessageFocusNode.hasFocus;
    });
  }

  // Change the textField directionality based on keyboard selected language
  void _changeTextDirectionality() {
    setState(() {
      textDirection = intl.Bidi.hasAnyRtl(textMessageController.text)
          ? TextDirection.rtl
          : TextDirection.ltr;
    });
  }

  @override
  void dispose() {
    super.dispose();
    textMessageFocusNode.removeListener(_changeTextDirectionality);
    textMessageFocusNode.removeListener(_onFocusChange);
    textMessageFocusNode.dispose();
    textMessageController.dispose();
  }

  // Send the record file
  void _sendRecord(File soundFile, String time) {
    log("record time:$time");
    List<String> timeParts = time.split(':');
    int totalSeconds = 0;
    if (timeParts.length == 2) {
      int minutes = int.tryParse(timeParts[0]) ?? 0;
      int seconds = int.tryParse(timeParts[1]) ?? 0;
      totalSeconds = minutes * 60 + seconds;
    }
    log("Total Seconds: $totalSeconds");
    widget.sendRecordMessage(soundFile, totalSeconds);
  }

// send the text message
  void _sendTextMessage() {
    widget.sendTextMessage(textMessageController.text);
    textMessageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: widget.padding ??
            const EdgeInsetsDirectional.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.surface),
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 8),
        ),
        child: Stack(
          children: [
            //* For Message Text and Add/emoji data
            Row(
              children: [
                // for Add/ Emoji button
                CircleAvatar(
                  radius: widget.leadingIconRadius ?? 15,
                  backgroundColor: theme.colorScheme.primary,
                  child: textMessageFocusNode.hasFocus
                      ? InkWell(
                          onTap: () {
                            // TODO : Show Emojis data
                          },
                          child: Icon(
                            Icons.emoji_emotions,
                            color: theme.colorScheme.secondary,
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            showDialog(
                                context: context,
                                builder: (_) => const AddMediaPopUp());
                          },
                          child: Icon(
                            Icons.add,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                ),
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.only(start: 4, end: 52),
                    child: TextFormFieldCustom(
                      textDirection: textDirection,
                      controller: textMessageController,
                      focusNode: textMessageFocusNode,
                      hintText: locale.type_message,
                      isBorderEnabled: false,
                    ),
                  ),
                ),
              ],
            ),
            //* For record Button and send message Button
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: textMessageFocusNode.hasFocus
                  ? IconButton(
                      onPressed: _sendTextMessage,
                      icon: Icon(
                        Icons.send,
                        color: theme.colorScheme.primary,
                      ),
                    )
                  : Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Container(
                        margin: const EdgeInsets.only(top: 10),
                        child: SizedBox(
                          height: 35,
                          width: 35,
                          child: FittedBox(
                            child: SocialMediaRecorder(
                              backGroundColor: theme.colorScheme.primary,
                              counterBackGroundColor: theme.colorScheme.shadow,
                              cancelTextBackGroundColor:
                                  theme.colorScheme.shadow,
                              recordIconBackGroundColor:
                                  theme.colorScheme.secondary,
                              cancelText: locale.cancel,
                              slideToCancelText: locale.slideToCancel,
                              cancelTextStyle:
                                  theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                              initRecordPackageWidth: 46,
                              recordIcon: Icon(
                                Icons.mic,
                                color: theme.colorScheme.background,
                              ),
                              recordIconWhenLockBackGroundColor:
                                  theme.colorScheme.primary,
                              radius: BorderRadius.circular(46),
                              sendRequestFunction: _sendRecord,
                              encode: AudioEncoderType.AAC,
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
