import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';

class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget({
    super.key,
    required this.name,
    required this.body,
    required this.userImg,
    this.contentImage,
  });

  final String name;
  final String body;
  final String userImg;
  final String? contentImage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return InkWell(
        onTap: () {},
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          leading: CachedImageUrlCircle(imgUrl: userImg),
          title: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          subtitle: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        body,
                        style: theme.textTheme.titleMedium!
                            .copyWith(color: theme.colorScheme.onTertiary),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          trailing: contentImage != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.asset(
                    AssetsImages.bookImage,
                    width: 60,
                  ),
                )
              : Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: theme.colorScheme.secondary)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        locale.follow,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const Gap(5),
                      Icon(
                        Icons.add_circle_outline_rounded,
                        size: 20,
                        color: theme.colorScheme.secondary,
                      )
                    ],
                  ),
                ),
        ));
  }
}
