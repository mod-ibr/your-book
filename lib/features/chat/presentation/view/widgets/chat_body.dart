import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/chat_avatar.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/chat_record.dart';

class ChatBodyWidget extends StatelessWidget {
  const ChatBodyWidget(
      {Key? key,
      required this.users,
      required this.isGroup,
      required this.isFiltering})
      : super(key: key);
  final List<Map<String, dynamic>> users;
  final bool isFiltering;

  final bool isGroup;

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // users view
        if (!isFiltering)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // recently text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  locale.recently,
                  style: theme.textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              // users list view
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 10,
                  ),
                  // user image and name
                  Expanded(
                    child: SizedBox(
                      height: 100,
                      child: ListView.builder(
                        itemCount: users.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                kSingleChatView,
                                arguments: {
                                  'user': users[index],
                                  "isGroup": isGroup,
                                },
                              );
                            },
                            child: ChatAvatarWidget(
                                isGroup: isGroup, user: users[index])),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

        const SizedBox(height: 20),
        // messages or group text
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            isGroup ? locale.groups : locale.messages,
            style: theme.textTheme.titleMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: users.length,
              itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      kSingleChatView,
                      arguments: {
                        'user': users[index],
                        "isGroup": isGroup,
                      },
                    );
                  },
                  child:
                      ChatRecordWidget(isGroup: isGroup, user: users[index])),
            ),
          ),
        )
      ],
    );
  }
}
