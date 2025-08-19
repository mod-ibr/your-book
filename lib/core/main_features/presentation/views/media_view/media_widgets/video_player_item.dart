import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/chewie_video_player_helper.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';

class VideoPlayerItem extends StatelessWidget {
  final File? videoFile;
  final String? videoUrl;
  const VideoPlayerItem({super.key, this.videoFile, this.videoUrl});

  @override
  Widget build(BuildContext context) {
    return ChewieVideoPlayerHelper(
      videoPlayerController: (videoFile != null)
          ? VideoPlayerController.file(
              videoFile!,
            )
          : VideoPlayerController.networkUrl(
              Uri.parse(videoUrl!),
            ),
      looping: true,
      source: (videoFile != null) ? MediaSource.file : MediaSource.network,
    );
  }
}
