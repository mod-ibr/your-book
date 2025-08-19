import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/privacy_setting_pop_up/privacy_setting_pop_up.dart';
import 'package:yourbook/features/settings/presentation/widgets/setting_title_record.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.account_setting,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Gap(20),
              SettingTitleRecord(
                  title: locale.my_friends, icon: AssetsIcons.warning),
              SettingsTileItem(
                text: locale.editProfile,
                onTap: () {
                  Navigator.pushNamed(context, kEditProfileViewView);
                },
              ),
              SettingsTileItem(
                text: locale.resetPassword,
                onTap: () {
                  Navigator.pushNamed(context, kResetPasswordView);
                },
              ),
              SettingsTileItem(
                text: locale.time_spend_on_app,
                onTap: () {
                  Navigator.pushNamed(context, kTimeSpendView);
                },
              ),
              const Gap(40),
              SettingTitleRecord(title: locale.about, icon: AssetsIcons.chats),
              SettingsTileItem(
                text: locale.about_us,
                onTap: () {
                  Navigator.pushNamed(context, kAboutUsView);
                },
              ),
              SettingsTileItem(
                text: locale.contact_info,
                onTap: () {
                  Navigator.pushNamed(context, kContactInfoView);
                },
              ),
              const Gap(40),
              SettingTitleRecord(
                  title: locale.support, icon: AssetsIcons.chats),
              SettingsTileItem(
                text: locale.contact_us,
                onTap: () {
                  Navigator.pushNamed(context, kContactUsView);
                },
              ),
              SettingsTileItem(
                text: locale.privacyPolicy,
                onTap: () {
                  Navigator.pushNamed(context, kPrivacyView);
                },
              ),
              SettingsTileItem(
                text: locale.terms_and_conditions,
                onTap: () {
                  Navigator.pushNamed(context, kTermsView);
                },
              ),
              SettingsTileItem(
                text: locale.help_center,
                onTap: () {
                  Navigator.pushNamed(context, kHelpCenterView);
                },
              ),
              const Gap(40),
              SettingTitleRecord(
                title: locale.privacy,
                builtInIcon: Icons.lock,
              ),
              SettingsTileItem(
                text: locale.follow_list,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.who_can_view_follow_list,
                            type: ProfileSettingPopUpTypes.privacy,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.favourite,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.who_can_view_favourite,
                            type: ProfileSettingPopUpTypes.privacy,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.who_comment_my_post,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.who_can_comments_my_posts,
                            type: ProfileSettingPopUpTypes.privacy,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.who_mention_me,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.who_can_mention_me,
                            type: ProfileSettingPopUpTypes.privacy,
                            showOnlyMe: false,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.activity_status,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.activity_status,
                            type: ProfileSettingPopUpTypes.activity,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.block_list,
                onTap: () {
                  Navigator.pushNamed(context, kBlockListView);
                },
              ),
              const Gap(40),
              SettingTitleRecord(
                title: locale.app_setting,
                builtInIcon: Icons.settings,
              ),
              SettingsTileItem(
                text: locale.language,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.select_language,
                            type: ProfileSettingPopUpTypes.language,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.notifications,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.notification_setting,
                            type: ProfileSettingPopUpTypes.notification,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.theme_mode,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.theme_mode,
                            type: ProfileSettingPopUpTypes.theme,
                          ));
                },
              ),
              const Gap(40),
              SettingTitleRecord(
                title: locale.login,
                icon: AssetsIcons.exit,
              ),
              SettingsTileItem(
                text: locale.save_account_info,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.save_login_data,
                            type: ProfileSettingPopUpTypes.noBody,
                          ));
                },
              ),
              SettingsTileItem(
                text: locale.switch_account,
                onTap: () {},
              ),
              SettingsTileItem(
                text: locale.logOut,
                onTap: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (_) => PrivacySettingPopUp(
                            title: locale.do_you_want_logout,
                            type: ProfileSettingPopUpTypes.noBody,
                          ));
                },
              ),
              const Gap(20)
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsTileItem extends StatelessWidget {
  const SettingsTileItem({
    super.key,
    required this.text,
    required this.onTap,
  });

  final String text;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 40,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 0),
          title: Text(
            text,
            style: theme.textTheme.bodyLarge,
          ),
          trailing: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.arrow_forward_ios_rounded)),
        ),
      ),
    );
  }
}
