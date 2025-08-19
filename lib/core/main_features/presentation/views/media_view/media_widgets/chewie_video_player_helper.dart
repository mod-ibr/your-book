import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:video_player/video_player.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import '../media_handler/media_picker_handler.dart';

class ChewieVideoPlayerHelper extends StatefulWidget {
  final VideoPlayerController videoPlayerController;
  final bool? looping;
  final MediaSource source;

  const ChewieVideoPlayerHelper({
    Key? key,
    required this.videoPlayerController,
    required this.source,
    this.looping,
  }) : super(key: key);

  @override
  State<ChewieVideoPlayerHelper> createState() =>
      _ChewieVideoPlayerHelperState();
}

class _ChewieVideoPlayerHelperState extends State<ChewieVideoPlayerHelper> {
  late ChewieController _chewieController;

  @override
  void didChangeDependencies() {
    chewieControllerInit(context);
    super.didChangeDependencies();
  }

  void chewieControllerInit(BuildContext context) {
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    _chewieController = ChewieController(
      videoPlayerController: widget.videoPlayerController,
      aspectRatio: 16 / 10,
      autoInitialize: true,
      looping: widget.looping ?? false,
      // controlsSafeAreaMinimum: const EdgeInsets.symmetric(horizontal: 12),
      optionsTranslation: OptionsTranslation(
        cancelButtonText: locale.cancel,
        playbackSpeedButtonText: locale.videoSpeed,
      ),
      showControlsOnInitialize: false,

      placeholder: Center(
        child: SvgPicture.asset(
          AssetsIcons.arrowRight,
          fit: BoxFit.cover,
          width: size.width * 0.26,
          height: size.width * 0.26,
        ),
      ),
      errorBuilder: (context, errorMessage) {
        return Center(
          child: Text(
            errorMessage,
            style: TextStyle(color: theme.colorScheme.onPrimary),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Chewie(
      controller: _chewieController,
    );
  }

  @override
  void dispose() {
    widget.videoPlayerController.dispose();
    _chewieController.dispose();
    super.dispose();
  }
}
