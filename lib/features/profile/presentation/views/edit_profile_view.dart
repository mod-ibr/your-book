import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/utils/functions/keyboard_status.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_image.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_view/edit_profile_view_content.dart';
import '../../../../core/localization/l10n.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: AppBarCustom(
        title: locale.profile,
        automaticallyImplyLeading: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final width = constraints.maxWidth;
          final double radius = height * 0.2;
          return Stack(
            children: [
              // Body
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: height - radius / 2,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onPrimary,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(width * 0.05),
                        topRight: Radius.circular(width * 0.05)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: radius * 0.6,
                        left: width * 0.04,
                        right: width * 0.04),
                    child: const EditProfileContent(),
                  ),
                ),
              ),
              // Profile Image
              Visibility(
                visible: !isKeyboardVisible(context: context),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ProfileImage(
                    radius: radius,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
