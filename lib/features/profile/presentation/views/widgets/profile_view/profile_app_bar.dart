import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/functions/keyboard_status.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_image.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_view/profile_view_content.dart';

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    const double topPadding = 2.2 * kToolbarHeight;
    return Stack(
      children: [
        // Body data
        const Column(
          children: [
            SizedBox(height: topPadding),
            // User Data
            Expanded(
              child: ViewBody(
                child: Padding(
                  padding: EdgeInsets.only(top: kToolbarHeight * 1.2),
                  child: SizedBox(
                    child: ProfileViewContent(),
                  ),
                ),
              ),
            ),
          ],
        ),

        // Profile Image
        Positioned.fill(
          top: topPadding * 0.6,
          child: Visibility(
            visible: !isKeyboardVisible(context: context),
            child: const Align(
              alignment: Alignment.topCenter,
              child: ProfileImage(
                isToEdit: false,
                radius: kToolbarHeight * 2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
