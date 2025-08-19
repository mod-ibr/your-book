import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/chat_media_item.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/done_cancel_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/pop_up_text_field.dart';

class MediaTypesPopUpWidget extends StatelessWidget {
  const MediaTypesPopUpWidget(
      {Key? key,
      required this.body,
      required this.mediaType,
      required this.icon,
      this.isLinks = false})
      : super(key: key);
  final Widget body;
  final bool isLinks;
  final String icon;

  final String mediaType;

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return AlertDialog(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(8),
        topRight: Radius.circular(8),
      )),
      contentPadding: const EdgeInsets.all(10),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * .7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // bar
            const PopUpBar(),
            const SizedBox(height: 10),
            // media title record
            Row(
              children: [
                ChatMediaItem(icon: icon),
                const SizedBox(width: 10),
                Text(
                  mediaType,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (isLinks)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // search on links text
                  Text(
                    locale.search_on_links,
                    style: theme.textTheme.bodyLarge!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  const PopUpTextField(),
                  const SizedBox(height: 20),
                ],
              ),
            // date text
            Text(
              "20-7-2023",
              style: theme.textTheme.bodyLarge!
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            body,
            const SizedBox(height: 10),
            DoneCancelButton(onDone: () {}, onCancel: () {}),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class MediaLinksBodyWidget extends StatelessWidget {
  const MediaLinksBodyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 130,
      child: ListView.builder(
        itemCount: 3,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: theme.colorScheme.surface,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          margin: const EdgeInsets.only(bottom: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // link text
              Text(
                "https://google.meet.1235",
                style: theme.textTheme.bodyMedium!
                    .copyWith(color: theme.colorScheme.surface),
              ),
              const Spacer(),
              // copy icon
              InkWell(
                onTap: () async {
                  await Clipboard.setData(
                          const ClipboardData(text: "https://google.meet.1235"))
                      .then((value) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied to clipboard')),
                    );
                  });
                },
                child: SvgPicture.asset(AssetsIcons.copy),
              ),
              const SizedBox(width: 5),
              // eye icon
              InkWell(
                onTap: () {},
                child: Icon(
                  Icons.remove_red_eye,
                  color: theme.colorScheme.surface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MediaImageVideoBodyWidget extends StatelessWidget {
  MediaImageVideoBodyWidget({Key? key, required this.isImages})
      : super(key: key);
  final bool isImages;

  final List<String> data = [
    "https://th.bing.com/th/id/OIP.0iqvqUM-_MntTZp4CMBaigHaEK?w=283&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7",
    "https://th.bing.com/th/id/R.01989e45ad1e9b93f01f59e3bbcdaf9d?rik=QoIdF8bsM%2b31ig&pid=ImgRaw&r=0",
    "https://th.bing.com/th/id/R.e7afbad5e7ec0908eb3e28cafb1e0998?rik=gPVYsouS6XaJUA&pid=ImgRaw&r=0",
    "https://wallup.net/wp-content/uploads/2017/11/23/524654-landscape-nature-blurred.jpg"
  ];
  
  // final VideoPlayerController _controller = VideoPlayerController.networkUrl(
  //   Uri.parse(
  //       "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"),
  // )..initialize();

  // final VideoPlayerController _controller =  VideoPlayerController.networkUrl(
  //   Uri.parse("https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"),
  // )..initialize();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 235,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 105,
        ),
        itemCount: data.length,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.surface,
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: 0,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: !isImages
                ? const VideoItemWidget(
                    videoUrl:
                        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4")
                : CachedNetworkImage(
                    height: double.infinity,
                    imageUrl: data[index],
                    fit: BoxFit.cover,
                  ),
          ),
        ),
      ),
    );
  }
}

class VideoItemWidget extends StatefulWidget {
  const VideoItemWidget({Key? key, required this.videoUrl}) : super(key: key);
  final String videoUrl;
  @override
  State<VideoItemWidget> createState() => _VideoItemWidgetState();
}

class _VideoItemWidgetState extends State<VideoItemWidget> {
  late final VideoPlayerController controller;

  @override
  void initState() {
    controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    )..initialize();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        VideoPlayer(controller),
        Center(
          child: InkWell(
            onTap: () {
              setState(() {
                controller.value.isPlaying
                    ? controller.pause()
                    : controller.play();
              });
            },
            child: Icon(
              controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
              color: Theme.of(context).colorScheme.secondary,
              size: 45,
            ),
          ),
        )
      ],
    );
  }
}

class MediaAudioBodyWidget extends StatelessWidget {
  const MediaAudioBodyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 230,
      child: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) => Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 5),
          child: FittedBox(
            child: VoiceMessageView(
              innerPadding: 10,
              size: 25,
              circlesColor: theme.colorScheme.secondary,
              backgroundColor: theme.colorScheme.secondary.withOpacity(.25),
              activeSliderColor: theme.colorScheme.primary,
              notActiveSliderColor:
                  theme.colorScheme.secondary.withOpacity(0.25),
              circlesTextStyle: theme.textTheme.titleMedium!.copyWith(
                color: theme.colorScheme.inverseSurface,
                fontWeight: FontWeight.bold,
              ),
              controller: VoiceController(
                audioSrc: 'https://dl.musichi.ir/1401/06/21/Ghors%202.mp3',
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
        ),
      ),
    );
  }
}

class MediaFilesBody extends StatefulWidget {
  const MediaFilesBody({Key? key, required this.filesPath}) : super(key: key);
  final List<String> filesPath;
  @override
  State<MediaFilesBody> createState() => _MediaFilesBodyState();
}

class _MediaFilesBodyState extends State<MediaFilesBody> {
  List<File> files = [];
  loadFiles() async {}

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
