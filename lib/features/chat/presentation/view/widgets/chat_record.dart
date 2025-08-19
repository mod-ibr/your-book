import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';
import 'package:yourbook/core/theme/colors/colors_palette.dart';

class ChatRecordWidget extends StatelessWidget {
  const ChatRecordWidget({Key? key, required this.isGroup, required this.user})
      : super(key: key);
  final bool isGroup;

  final Map<String, dynamic> user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        // user data
        Row(
          children: [
            // image
            SizedBox(
              height: 70,
              width: 70,
              child: Stack(
                children: [
                  const Align(
                    alignment: Alignment.center,
                    child: CachedImageUrlCircle(
                      radius: 30,
                      imgUrl:
                          "https://th.bing.com/th/id/R.b21c833ff2595b476b979c37b0d95794?rik=JSask%2brudPCm5A&pid=ImgRaw&r=0",
                    ),
                  ),
                  if (!isGroup)
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.colorScheme.background,
                            width: 3,
                          ),
                          color: user['online'] == true
                              ? LightPalette.green
                              : LightPalette.red,
                        ),
                      ),
                    )
                ],
              ),
            ),
            const SizedBox(width: 10),
            // name and last message
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user['name'],
                  style: theme.textTheme.titleSmall!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                // const SizedBox(height: 5,),
                Text(
                  "Okey sure!!",
                  style: theme.textTheme.bodyMedium!.copyWith(
                      color: theme.colorScheme.onSecondary.withOpacity(.7),
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            // last message date and state
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "12:25 PM",
                  style: theme.textTheme.titleSmall!.copyWith(
                      color: theme.colorScheme.onSecondary.withOpacity(.7)),
                ),
                (user['unReadMessage'] != 0)
                    ? CircleAvatar(
                        radius: 8,
                        backgroundColor: theme.colorScheme.primary,
                        child: Text(
                          user['unReadMessage'].toString(),
                          style: theme.textTheme.bodySmall!.copyWith(
                              fontSize: 8,
                              color: theme.colorScheme.background,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    : SvgPicture.asset(
                        AssetsIcons.messageIsRead,
                        colorFilter: ColorFilter.mode(
                            user['isSeen']
                                ? LightPalette.green
                                : theme.colorScheme.onSecondary,
                            BlendMode.srcIn),
                      ),
              ],
            ),
          ],
        ),
        Divider(
          height: 15,
          color: theme.colorScheme.onSecondary,
        )
      ],
    );
  }
}
