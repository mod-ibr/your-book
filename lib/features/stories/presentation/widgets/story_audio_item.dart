
import 'package:flutter/material.dart';
import 'package:voice_message_package/voice_message_package.dart';

class StoryAudioItem extends StatefulWidget {
  const StoryAudioItem({Key? key,required this.voiceController}) : super(key: key);
  final VoiceController voiceController ;

  @override
  State<StoryAudioItem> createState() => _StoryAudioItemState();
}

class _StoryAudioItemState extends State<StoryAudioItem> {

  @override
  void dispose() {
    widget.voiceController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return  Container(
      color: theme.colorScheme.primary.withOpacity(.5),
      height: double.infinity,
      width: double.infinity,
      child: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * .7,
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
              controller: widget.voiceController,
            ),
          ),
        ),
      ),
    );
  }
}
