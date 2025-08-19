import 'dart:io';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';

class ImageViewerItem extends StatelessWidget {
  final String? mediaUrl;
  final File? mediaFile;

  const ImageViewerItem({Key? key, this.mediaUrl, this.mediaFile})
      : super(key: key);

  ImageProvider? _getImage({required String? url, required File? imageFile}) {
    // The priority is for Image file
    if ((imageFile != null && url != null && url.isNotEmpty) ||
        imageFile != null) {
      return Image.file(imageFile).image;
    } else if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return Image.asset(
      AssetsImages.appIcon,
      fit: BoxFit.cover,
    ).image;
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return PhotoView(
      imageProvider: _getImage(url: mediaUrl, imageFile: mediaFile),
      loadingBuilder: (context, event) => Center(
        child: CircularProgressIndicator(
          color: theme.colorScheme.primary,
        ),
      ),
      errorBuilder: (context, error, stackTrace) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            Icons.person_outline_rounded,
            size: size.width * 0.5,
            color: theme.colorScheme.surface,
          ),
          const SizedBox(height: 25),
          Text(
            locale.noProvidedImage,
            textAlign: TextAlign.center,
            style: theme.textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}