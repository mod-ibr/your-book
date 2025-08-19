import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/image_viewer_item.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/video_player_item.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'dart:io';
import 'media_handler/media_picker_handler.dart';

class MediaViewer extends StatefulWidget {
  final List<MediaViewerData> mediaViewerData;
  final int initialIndex;
  final VoidCallback? done;

  const MediaViewer({
    Key? key,
    required this.mediaViewerData,
    this.initialIndex = 0,
    this.done,
  }) : super(key: key);

  @override
  State<MediaViewer> createState() => _MediaViewerState();
}

class _MediaViewerState extends State<MediaViewer> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.onPrimary,
      appBar: AppBarCustom(
        automaticallyImplyLeading: true,
        actions: widget.done != null
            ? [
                IconButton(
                  onPressed: widget.done!,
                  icon: Icon(
                    Icons.check,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.cancel,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
              ]
            : null,
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.mediaViewerData.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final arguments = widget.mediaViewerData[index];
          return arguments.mediaSort == MediaSort.video
              ? Center(
                  child: VideoPlayerItem(
                    videoFile: arguments.mediaFile,
                    videoUrl: arguments.mediaUrl,
                  ),
                )
              : ImageViewerItem(
                  mediaFile: arguments.mediaFile,
                  mediaUrl: arguments.mediaUrl,
                );
        },
      ),
    );
  }
}

class MediaViewerData {
  final MediaSort mediaSort;
  final String? mediaUrl;
  final File? mediaFile;
  const MediaViewerData({
    required this.mediaSort,
    this.mediaUrl,
    this.mediaFile,
  });
}
