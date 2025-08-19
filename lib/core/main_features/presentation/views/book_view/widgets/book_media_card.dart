import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/data/models/list_media_response/media_data.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url.dart';

class MediaCardBook extends StatelessWidget {
  final MediaData bookMedia;
  const MediaCardBook({
    super.key,
    required this.bookMedia,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      children: [
        Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 6,
          child: Container(
            height: size.width * 0.3,
            width: size.width * 0.3,
            margin: const EdgeInsets.all(2),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: CachedImageUrlWidget(
              imgUrl: bookMedia.originalUrl ?? "",
            ),
          ),
        ),
        Text(
          bookMedia.name ?? "",
          maxLines: 1,
          overflow: TextOverflow.fade,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AssetsIcons.share),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(AssetsIcons.favorite),
            )
          ],
        ),
      ],
    );
  }
}
