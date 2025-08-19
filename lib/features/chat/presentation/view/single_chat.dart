import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/audio_view/social_media_text_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/chat_avatar.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/call_new_user_pop_up.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/chat_pop_up.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/message_bubble.dart';

class SingleChatView extends StatefulWidget {
  const SingleChatView({Key? key, required this.user, required this.isGroup})
      : super(key: key);
  final Map<String, dynamic> user;
  final bool isGroup;

  @override
  State<SingleChatView> createState() => _SingleChatViewState();
}

class _SingleChatViewState extends State<SingleChatView> {
  List<Map<String, dynamic>> messages = [
    {
      'message': "Hi dear I am mohammad",
      "isMe": true,
      "date": "",
      "isRecord": false,
    },
    {
      'message': "Wanna talk with you are you here ?",
      "isMe": true,
      "date": "12:15 PM",
      "isRecord": false,
    },
    {
      'message': "Hi ,Yes",
      "isMe": false,
      "date": "",
      "isRecord": false,
    },
    {
      'message': "Awesome let's meet up",
      "isMe": false,
      "date": "12:17 PM",
      "isRecord": false,
    },
    {
      'message': "",
      "isMe": true,
      "date": "12:20 PM",
      "isRecord": true,
    },
    {
      'message': "Okay sure",
      "isMe": false,
      "date": "12:22PM",
      "isRecord": false,
    },
  ];
  bool showMessages = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: widget.isGroup ? locale.groups : locale.chats,
        centerTitle: true,
        automaticallyImplyLeading: true,
        actions: [
          // call button
          InkWell(
            onTap: () {
              showDialog(
                  context: context,
                  builder: (_) => CallNewUserPopUp(
                        isGroup: widget.isGroup,
                      ));
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: SvgPicture.asset(AssetsIcons.call),
            ),
          ),
          // video call button
          InkWell(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: SvgPicture.asset(AssetsIcons.videoCall),
            ),
          ),
          // more button
          InkWell(
            onTap: () {
              showDialog(
                  context: context,
                  builder: (_) => ChatPopUp(isGroup: widget.isGroup));
            },
            child: Icon(
              Icons.more_vert,
              color: theme.colorScheme.background,
            ),
          ),
        ],
      ),
      body: ViewBody(
        applyPadding: false,
        child: Column(
          children: [
            const SizedBox(height: 20),
            // user data view
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChatAvatarWidget(
                  isGroup: false,
                  user: widget.user,
                  showName: false,
                ),
                const SizedBox(width: 10),
                Text(
                  widget.user['name'],
                  style: theme.textTheme.titleSmall!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            // messages list view
            (showMessages)
                ? Expanded(
                    child: ListView.builder(
                      itemCount: messages.length,
                      itemBuilder: (context, index) => MessageBubble(
                        message: messages[index],
                      ),
                    ),
                  )
                : const Spacer(),
            // text field
            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
              child: SocialMediaTextField(
                sendRecordMessage: (file, seconds) {},
                sendTextMessage: (message) {},
                borderRadius: 16,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
