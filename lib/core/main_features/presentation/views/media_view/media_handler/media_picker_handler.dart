import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:yourbook/core/localization/l10n.dart';

enum MediaSource { network, file }

enum MediaSort { video, image, audio }

class MediaPickerHandler {
  /// This class is to pick one or more media from the user device gallery or camera
  /// and crop an image to be a circle-like profile image or usual cropping.
  /// Just take an instance from this class and adjust the initial values in your constructor as you like.
  HLImagePicker picker = HLImagePicker();
  bool isCroppingEnabled;
  int maxSelectedAssets;
  MediaType mediaType;
  bool isExportThumbnail;
  bool enablePreview;
  bool usedCameraButton;
  int numberOfColumn;
  double compressQuality;
  double maxFileSizeInMb;
  int videoMaxDurationInSec;
  CroppingStyle croppingStyle;
  MediaPickerHandler({
    this.isCroppingEnabled = true,
    this.maxSelectedAssets = 1,
    this.mediaType = MediaType.image,
    this.isExportThumbnail = true,
    this.enablePreview = true,
    this.usedCameraButton = true,
    this.numberOfColumn = 3,
    this.compressQuality = 0.9,
    this.maxFileSizeInMb = 2 * 1024,
    this.videoMaxDurationInSec = 30,
    this.croppingStyle = CroppingStyle.normal,
  });

  Future<List<HLPickerItem>?> openPicker({
    required BuildContext context,
    List<HLPickerItem>? oldSelectedImages,
  }) async {
    final locale = getL10n(context);
    try {
      return await picker.openPicker(
        localized: LocalizedImagePicker(
          cancelText: locale.cancel,
          cropCancelText: locale.cancel,
          cropDoneText: locale.done,
          cropTitleText: locale.editImage,
          doneText: locale.done,
          loadingText: locale.loading,
          okText: locale.ok,
          noCameraPermissionText: locale.noCameraPermission,
          noRecordAudioPermissionText: locale.noRecordAudioPermission,
          noAlbumPermissionText: locale.noAlbumPermission,
          defaultAlbumName: locale.defaultAlbum,
          emptyMediaText: locale.emptyMedia,
          maxDurationErrorText: locale.maxDurationError,
          maxFileSizeErrorText: locale.maxFileSizeError,
          maxSelectedAssetsErrorText: locale.maxSelectedAssetsError,
        ),
        cropping: isCroppingEnabled,
        selectedIds: oldSelectedImages?.map((e) => e.id).toList(),
        pickerOptions: HLPickerOptions(
          mediaType: mediaType,
          enablePreview: enablePreview,
          isExportThumbnail: isExportThumbnail,
          thumbnailCompressFormat: CompressFormat.jpg,
          thumbnailCompressQuality: 0.9,
          maxSelectedAssets: maxSelectedAssets,
          usedCameraButton: usedCameraButton,
          numberOfColumn: numberOfColumn,
          maxDuration: videoMaxDurationInSec,
          maxFileSize: maxFileSizeInMb,
        ),
        cropOptions: HLCropOptions(
          compressQuality: compressQuality,
          compressFormat: CompressFormat.jpg,
          croppingStyle: croppingStyle,
        ),
      );
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  Future<HLPickerItem?> openCropper({
    required String imagePath,
    required BuildContext context,
  }) async {
    final locale = getL10n(context);
    try {
      return await picker.openCropper(
        imagePath,
        localized: LocalizedImageCropper(
          cropCancelText: locale.cancel,
          cropDoneText: locale.done,
          cropTitleText: locale.editImage,
        ),
        cropOptions: HLCropOptions(
          compressQuality: compressQuality,
          compressFormat: CompressFormat.jpg,
          croppingStyle: croppingStyle,
        ),
      );
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  static bool isVideo({required HLPickerItem media}) {
    return media.type == "video";
  }

  static File? getMediaImage({required HLPickerItem media}) {
    File? image = isVideo(media: media)
        ? (media.thumbnail != null)
            ? File(media.thumbnail!)
            : null
        : File(media.path);

    return image;
  }
}
