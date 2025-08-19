import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hl_image_picker/hl_image_picker.dart';

import 'media_picker_handler.dart';
import '../media_viewer.dart';
import '../selected_media_viewer.dart';

void openSingleMediaViewer({
  required BuildContext context,
  File? imageFile,
  String? mediaUrl,
  MediaSort mediaSort = MediaSort.image,
}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => MediaViewer(
        mediaViewerData: [
          MediaViewerData(
            mediaSort: mediaSort,
            mediaFile: imageFile,
            mediaUrl: mediaUrl,
          )
        ],
      ),
    ),
  );
}

void openMultiMediaViewer({
  required BuildContext context,
  required int index,
  required List<HLPickerItem> mediaList,
}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => MediaViewer(
        initialIndex: index,
        mediaViewerData: List.generate(
          mediaList.length,
          (index) {
            final bool isVideoFile =
                MediaPickerHandler.isVideo(media: mediaList[index]);
            return MediaViewerData(
              mediaSort: isVideoFile ? MediaSort.video : MediaSort.image,
              mediaFile: File(mediaList[index].path),
            );
          },
        ),
      ),
    ),
  );
}

void openSelectedMediaViewer({
  required BuildContext context,
  required List<HLPickerItem> mediaList,
  required MediaPickerHandler mediaPickerHandler,
  required void Function(List<HLPickerItem>) onSubmit,
}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => SelectedMediaViewer(
        selectedMediaList: mediaList,
        mediaPickerHandler: mediaPickerHandler,
        submit: onSubmit,
      ),
    ),
  );
}
