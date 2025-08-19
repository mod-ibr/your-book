import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';
import 'package:yourbook/core/theme/colors/colors_palette.dart';

class ChatAvatarWidget extends StatelessWidget {
  const ChatAvatarWidget(
      {Key? key,
      required this.isGroup,
      required this.user,
      this.showName = true})
      : super(key: key);
  final bool isGroup;
  final bool showName;

  final Map<String, dynamic> user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          // image
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: theme.colorScheme.primary, width: 2),
            ),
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
                // online widget
                if (!isGroup)
                  Positioned(
                    bottom: 0,
                    right: 0,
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
          // name
          if (showName)
            Text(
              user['name'],
              style: theme.textTheme.titleSmall,
            )
        ],
      ),
    );
  }
}
