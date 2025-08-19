import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/done_cancel_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/pop_up_widgets/pop_up_text_field.dart';

class CallNewUserPopUp extends StatelessWidget {
  const CallNewUserPopUp({Key? key, required this.isGroup}) : super(key: key);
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
              if (isGroup)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locale.group_info,
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: CachedNetworkImage(
                              imageUrl:
                                  "https://th.bing.com/th/id/R.a2832c138f8bf6c66be092a3ba5ef827?rik=vDW7dtvxUwawkg&pid=ImgRaw&r=0",
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: theme.colorScheme.surface,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: locale.writeTextHere,
                                  hintStyle: theme.textTheme.bodySmall,
                                ),
                              )),
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              // search on chat text
              Text(
                isGroup ? locale.new_user_to_group : locale.new_user_to_call,
                style: theme.textTheme.bodyLarge!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              // text field
              PopUpTextField(
                hintText: locale.search_user_name,
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: MediaQuery.of(context).size.height * .2,
                child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) => Container(
                    // height: 40,
                    margin: const EdgeInsets.only(bottom: 5),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: theme.colorScheme.surface,
                        )),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: CachedNetworkImage(
                              imageUrl:
                                  "https://th.bing.com/th/id/R.8c012738dc65a6c1abf2817ac8f1c8f5?rik=SPT%2fyv%2f9JLPTDA&pid=ImgRaw&r=0",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Amir",
                          style: theme.textTheme.bodySmall,
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.add,
                            color: theme.colorScheme.surface,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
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
