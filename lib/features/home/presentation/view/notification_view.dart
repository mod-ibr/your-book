import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/home/presentation/widgets/custom_search_field.dart';
import 'package:yourbook/features/home/presentation/widgets/notification_item_widget.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> users = [
      'Ali Ahmed',
      'Samar Tarek',
      'Wezo Elshenawy',
    ];
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.notifications,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const CustomSearchField(),
            Expanded(
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  return NotificationItemWidget(
                      name: users[index],
                      body: 'Starting Following You.',
                      userImg:
                          'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male1084237525421.jpg');
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
