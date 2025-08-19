import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';

class CachedImageUrlWidget extends StatelessWidget {
  final Widget? placeholder;
  const CachedImageUrlWidget({
    super.key,
    required this.imgUrl,
    this.placeholder,
  });

  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    return imgUrl.isNotEmpty
        ? CachedNetworkImage(
            imageUrl: imgUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) {
              if (url.isEmpty) {
                return _errorWidget();
              }
              return Container(
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              );
            },
            errorWidget: (context, url, error) => _errorWidget(),
          )
        : _errorWidget();
  }

  Widget _errorWidget() {
    return placeholder ??
        Image.asset(
          AssetsImages.appIcon,
          fit: BoxFit.cover,
        );
  }
}
