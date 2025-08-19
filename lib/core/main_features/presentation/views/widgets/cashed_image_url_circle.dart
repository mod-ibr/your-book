import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CachedImageUrlCircle extends StatelessWidget {
  final double? radius;
  final Widget? placeholder;
  final bool enableBorder;
  const CachedImageUrlCircle({
    super.key,
    required this.imgUrl,
    this.radius,
    this.placeholder,
    this.enableBorder = true,
  });

  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final radius = this.radius ?? size.height * 0.03;
    return imgUrl.isNotEmpty
        ? FittedBox(
            fit: BoxFit.scaleDown,
            child: CachedNetworkImage(
              imageBuilder: (context, imageProvider) => Container(
                decoration:
                    BoxDecoration(border: Border.all(), shape: BoxShape.circle),
                child: CircleAvatar(
                  backgroundImage: imageProvider,
                  radius: radius,
                ),
              ),
              imageUrl: imgUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) {
                if (url.isEmpty) {
                  return _errorWidget();
                }
                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
              errorWidget: (context, url, error) => _errorWidget(),
            ),
          )
        : _errorWidget();
  }

  Widget _errorWidget() {
    return Container(
      decoration: BoxDecoration(border:(enableBorder)? Border.all():null, shape: BoxShape.circle),
      child: CircleAvatar(
        backgroundColor: Colors.transparent,
        radius: radius,
        child: placeholder ??
            Icon(
              Icons.person,
              size: radius,
            ),
      ),
    );
  }
}
