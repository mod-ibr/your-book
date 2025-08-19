import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/action_on_chat_item.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/chat_media_item.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/done_cancel_btn.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/media_types_pup_up.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/pop_up_text_field.dart';

class ChatPopUp extends StatelessWidget {
  const ChatPopUp({Key? key, required this.isGroup}) : super(key: key);
  final bool isGroup;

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
      content: SizedBox(
        width: MediaQuery.of(context).size.width * .8,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // bar
              const PopUpBar(),
              const SizedBox(height: 20),
              // search on chat text
              Text(
                isGroup ? locale.search_on_group : locale.search_on_chat,
                style: theme.textTheme.bodyLarge!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              // text field
              const PopUpTextField(),
              const SizedBox(height: 20),
              // chat or group media text
              Text(
                isGroup ? locale.group_media : locale.chat_media,
                style: theme.textTheme.bodyLarge!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              // chat or group media items
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      showDialog(
                          context: context,
                          builder: (_) => MediaTypesPopUpWidget(
                                body: const MediaLinksBodyWidget(),
                                isLinks: true,
                                icon: AssetsIcons.link,
                                mediaType: locale.links,
                              ));
                    },
                    child: const ChatMediaItem(icon: AssetsIcons.link),
                  ),
                  InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => MediaTypesPopUpWidget(
                              body: MediaImageVideoBodyWidget(
                                isImages: true,
                              ),
                              icon: AssetsIcons.image,
                              mediaType: locale.images),
                        );
                      },
                      child: const ChatMediaItem(icon: AssetsIcons.image)),
                  InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => MediaTypesPopUpWidget(
                              body: MediaImageVideoBodyWidget(
                                isImages: false,
                              ),
                              icon: AssetsIcons.image,
                              mediaType: locale.videos),
                        );
                      },
                      child: const ChatMediaItem(icon: AssetsIcons.video)),
                  InkWell(
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (_) => MediaTypesPopUpWidget(
                                body: const MediaAudioBodyWidget(),
                                mediaType: locale.audio,
                                icon: AssetsIcons.audio));
                      },
                      child: const ChatMediaItem(icon: AssetsIcons.audio)),
                  InkWell(
                      onTap: () {},
                      child: const ChatMediaItem(icon: AssetsIcons.document)),
                ],
              ),
              const SizedBox(height: 20),
              if (isGroup)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // group info
                    Text(
                      locale.group_info,
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    // group info box
                    Container(
                      height: 36,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1),
                          border: Border.all(
                            color: theme.colorScheme.onTertiary.withOpacity(.5),
                          )),
                      child: Text(
                        "My Team",
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: theme.colorScheme.surface),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // group image
                    Text(
                      locale.group_image,
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    // group image box
                    Container(
                      height: 36,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(1),
                          border: Border.all(
                            color: theme.colorScheme.onTertiary.withOpacity(.5),
                          )),
                      child: Text(
                        "My Team",
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: theme.colorScheme.surface),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              // action on chat text
              Text(
                isGroup ? locale.action_on_group : locale.action_on_chat,
                style: theme.textTheme.bodyLarge!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),

              InkWell(
                  onTap: () {},
                  child: ActionOnChatItem(
                      icon: AssetsIcons.delete,
                      text:
                          isGroup ? locale.delete_group : locale.delete_chat)),
              InkWell(
                  onTap: () {},
                  child: ActionOnChatItem(
                      icon: AssetsIcons.download,
                      text: isGroup
                          ? locale.archive_group
                          : locale.archive_chat)),
              InkWell(
                  onTap: () {},
                  child: ActionOnChatItem(
                      icon: AssetsIcons.minus,
                      text: locale.turn_off_notification)),
              InkWell(
                  onTap: () {},
                  child: ActionOnChatItem(
                      icon: AssetsIcons.minus,
                      text: isGroup ? locale.block_group : locale.block_user)),
              if (isGroup)
                InkWell(
                    onTap: () {},
                    child: ActionOnChatItem(
                        icon: AssetsIcons.exit, text: locale.exit_group)),
              InkWell(
                  onTap: () {},
                  child: ActionOnChatItem(
                      icon: AssetsIcons.warning, text: locale.report_problem)),
              const SizedBox(height: 20),
              DoneCancelButton(onDone: () {}, onCancel: () {}),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
