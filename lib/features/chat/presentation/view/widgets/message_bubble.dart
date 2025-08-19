import 'package:flutter/material.dart';
import 'package:voice_message_package/voice_message_package.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({Key? key, required this.message}) : super(key: key);
  final Map<String, dynamic> message;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // message or record
          Align(
            alignment: message['isMe']
                ? AlignmentDirectional.centerStart
                : AlignmentDirectional.centerEnd,
            child: message['isRecord']
                ? SizedBox(
                    width: size.width * .6,
                    child: FittedBox(
                      child: VoiceMessageView(
                        innerPadding: 10,
                        circlesColor: message['isMe'] == true
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.primary.withOpacity(.8),
                        backgroundColor: message['isMe'] == true
                            ? theme.colorScheme.secondary.withOpacity(.25)
                            : theme.colorScheme.primary.withOpacity(.25),
                        activeSliderColor: theme.colorScheme.primary,
                        notActiveSliderColor: message['isMe'] == true
                            ? theme.colorScheme.secondary.withOpacity(0.25)
                            : theme.colorScheme.primary.withOpacity(0.25),
                        circlesTextStyle: theme.textTheme.titleMedium!.copyWith(
                          color: theme.colorScheme.inverseSurface,
                          fontWeight: FontWeight.bold,
                        ),
                        controller: VoiceController(
                          audioSrc:
                              'https://dl.musichi.ir/1401/06/21/Ghors%202.mp3',
                          maxDuration: const Duration(
                            seconds: 4,
                          ),
                          onComplete: () {},
                          onPause: () {},
                          onPlaying: () {},
                          onError: (err) {},
                          isFile: false,
                        ),
                      ),
                    ),
                  )
                : Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: message['isMe'] == true
                          ? theme.colorScheme.secondary.withOpacity(.25)
                          : theme.colorScheme.primary.withOpacity(.25),
                    ),
                    child: Text(
                      message['message'],
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
          ),
          // date
          if (message['date'].isNotEmpty)
            Align(
              alignment: message['isMe']
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: Text(
                message['date'],
                style: theme.textTheme.bodySmall,
              ),
            )
        ],
      ),
    );
  }
}
