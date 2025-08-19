import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/chat_media_item.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';

class AddMediaPopUp extends StatelessWidget {
  const AddMediaPopUp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return AlertDialog(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(8),
        topRight: Radius.circular(8),
      )),
      contentPadding: const EdgeInsets.all(10),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // bar
            const PopUpBar(),
            const SizedBox(height: 20),

            // choose media type text
            Text(
              locale.choose_media_type,
              style: theme.textTheme.bodyLarge!
                  .copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            // chat or group media items
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    onTap: () {},
                    child: const ChatMediaItem(icon: AssetsIcons.image)),
                InkWell(
                    onTap: () {},
                    child: const ChatMediaItem(icon: AssetsIcons.video)),
                InkWell(
                    onTap: () {},
                    child: const ChatMediaItem(icon: AssetsIcons.audio)),
                InkWell(
                    onTap: () {},
                    child: const ChatMediaItem(icon: AssetsIcons.document)),
              ],
            ),
            const SizedBox(height: 20),
            // done and cancel buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // done button
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: theme.colorScheme.primary,
                  ),
                  child: Text(
                    locale.done.toUpperCase(),
                    style: theme.textTheme.bodySmall!.copyWith(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 20),
                // cancel button
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: theme.colorScheme.background,
                      border: Border.all(
                        color: theme.colorScheme.secondary,
                      )),
                  child: Text(
                    locale.cancel.toUpperCase(),
                    style: theme.textTheme.bodySmall!.copyWith(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
