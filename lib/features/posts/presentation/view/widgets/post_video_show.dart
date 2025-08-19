
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class PostVideoShow extends StatefulWidget {
  final String videoUrl;
  const PostVideoShow({super.key, required this.videoUrl});

  @override
  State<PostVideoShow> createState() => _PostVideoShowState();
}

class _PostVideoShowState extends State<PostVideoShow> {
  late VideoPlayerController videoPlayerController ;

  @override
  void initState() {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))..initialize();
    super.initState();
  }
  @override
  void dispose() {
    videoPlayerController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: videoPlayerController.value.aspectRatio,
      child: Stack(
        children: [
          VideoPlayer(videoPlayerController),
          VideoProgressIndicator(videoPlayerController, allowScrubbing: true),
          Center(
            child: IconButton(
              onPressed: () {
                setState(() {
                  videoPlayerController.value.isPlaying ? videoPlayerController.pause() : videoPlayerController.play();
                });
              },
              icon: Icon(
                videoPlayerController.value.isPlaying ? Icons.pause : Icons.play_arrow,
                color: Theme.of(context).colorScheme.background,
                size: 50,
              ),
            ),
          )
        ],
      ),
    );
  }
}
