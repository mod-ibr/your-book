import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import '../../../../localization/l10n.dart';
import '../widgets/empty_widget.dart';
import '../widgets/view_body.dart';
import 'media_handler/media_viewer_handler.dart';
import 'media_widgets/selected_media_card.dart';

class SelectedMediaViewer extends StatefulWidget {
  final List<HLPickerItem> selectedMediaList;
  final MediaPickerHandler mediaPickerHandler;
  final void Function(List<HLPickerItem> mediaList) submit;
  const SelectedMediaViewer({
    super.key,
    required this.mediaPickerHandler,
    required this.selectedMediaList,
    required this.submit,
  });

  @override
  State<SelectedMediaViewer> createState() => _SelectedMediaViewerState();
}

class _SelectedMediaViewerState extends State<SelectedMediaViewer> {
  late List<HLPickerItem> mediaList;
  @override
  void initState() {
    mediaList = widget.selectedMediaList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBarCustom(
        centerTitle: false,
        automaticallyImplyLeading: true,
        title: locale.selectedMemory,
        actions: [
          IconButton(
            onPressed: () {
              widget.submit(mediaList);
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.check,
              color: theme.colorScheme.onPrimary,
            ),
          ),
          IconButton(
            onPressed: () async {
              log(" Before mediaList length : ${mediaList.length}");

              mediaList = await widget.mediaPickerHandler.openPicker(
                      context: context, oldSelectedImages: mediaList) ??
                  mediaList;
              log("After mediaList length : ${mediaList.length}");
              setState(() {});
            },
            icon: Icon(
              Icons.add,
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ],
      ),
      body: ViewBody(
        child: mediaList.isEmpty
            ? EmptyWidget(
                label: locale.emptyMedia,
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8.0,
                        crossAxisSpacing: 8.0,
                      ),
                      padding: const EdgeInsets.all(8.0),
                      itemCount: mediaList.length,
                      itemBuilder: (context, index) {
                        File? imageFile = MediaPickerHandler.getMediaImage(
                            media: mediaList[index]);
                        final bool isVideoFile =
                            MediaPickerHandler.isVideo(media: mediaList[index]);

                        return InkWell(
                          onTap: () => openMultiMediaViewer(
                            context: context,
                            index: index,
                            mediaList: mediaList,
                          ),
                          child: SelectedMediaCard(
                              cropMedia: () async {
                                mediaList[index] =
                                    await widget.mediaPickerHandler.openCropper(
                                            imagePath: mediaList[index].path,
                                            context: context) ??
                                        mediaList[index];
                                setState(() {});
                              },
                              deleteMedia: () =>
                                  setState(() => mediaList.removeAt(index)),
                              placeholderImage: imageFile!,
                              mediaFile: File(mediaList[index].path),
                              isVideo: isVideoFile,
                              index: index),
                        );
                      },
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
