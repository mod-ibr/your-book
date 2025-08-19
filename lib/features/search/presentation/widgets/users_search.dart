import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';

class UsersSearchBuilder extends StatelessWidget {
  const UsersSearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) {
        return InkWell(
            onTap: () {},
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              leading: const CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(AssetsImages.avatarMale),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Sayed Abdulaziz',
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
              trailing: Container(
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
      },
    );
  }
}
