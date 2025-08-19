import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import '../../../../../../core/main_features/data/models/list_books_response/book_data.dart';

class ProfileBookCard extends StatelessWidget {
  final BookData bookData;
  const ProfileBookCard({
    super.key,
    required this.bookData,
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
          color: theme.colorScheme.onPrimary,
          elevation: 6,
          child: Container(
            height: size.width * 0.3,
            width: size.width * 0.3,
            margin: const EdgeInsets.all(2),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: theme.colorScheme.onPrimary,
            ),
            child: Image.asset(
              AssetsImages.appIcon,
            ),
          ),
        ),
        Text(
          bookData.title ?? "",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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
