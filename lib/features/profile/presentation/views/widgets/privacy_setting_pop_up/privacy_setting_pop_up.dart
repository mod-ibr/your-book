import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/done_cancel_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/pop_up_bar.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class PrivacySettingPopUp extends StatefulWidget {
  const PrivacySettingPopUp(
      {Key? key,
      required this.type,
      this.showOnlyMe = true,
      required this.title,
      this.onDone})
      : super(key: key);
  final bool showOnlyMe;
  final String title;
  final Function()? onDone;
  final ProfileSettingPopUpTypes type;
  @override
  State<PrivacySettingPopUp> createState() => _PrivacySettingPopUpState();
}

class _PrivacySettingPopUpState extends State<PrivacySettingPopUp> {
  bool all = true;
  List<bool> checkBoxValues = [];
  List<String> bodyList = [];

  getBodyList() {
    final locale = getL10n(context);
    if (widget.type == ProfileSettingPopUpTypes.privacy) {
      bodyList = [
        locale.all,
        locale.my_friends,
        locale.friends_of_friends,
        locale.only_me
      ];
      checkBoxValues = widget.showOnlyMe
          ? [true, false, false, false]
          : [true, false, false];
    } else if (widget.type == ProfileSettingPopUpTypes.activity ||
        widget.type == ProfileSettingPopUpTypes.notification) {
      bodyList = [locale.turn_on, locale.turn_off];
      checkBoxValues = [true, false];
    } else if (widget.type == ProfileSettingPopUpTypes.language) {
      bodyList = ["English", "Arabic"];
      checkBoxValues = [true, false];
    } else if (widget.type == ProfileSettingPopUpTypes.theme) {
      bodyList = [locale.light, locale.dark];
      checkBoxValues = [true, false];
    } else if (widget.type == ProfileSettingPopUpTypes.storyType) {
      bodyList = [locale.text, locale.media, locale.audio];
      checkBoxValues = [true, false, false];
    } else {
      bodyList = [];
      checkBoxValues = [];
    }
  }

  @override
  void didChangeDependencies() {
    getBodyList();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final locale = getL10n(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(10),
          const PopUpBar(),
          const Gap(20),
          Text(
            widget.title,
            style: theme.textTheme.titleSmall!
                .copyWith(fontWeight: FontWeight.w600),
          ),
          const Gap(15),
          // check box list
          SizedBox(
            height: checkBoxValues.length * 45,
            child: ListView.builder(
              itemCount: checkBoxValues.length,
              itemBuilder: (context, index) => Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                margin: const EdgeInsets.only(bottom: 5),
                decoration: BoxDecoration(
                  color: checkBoxValues[index] == true
                      ? theme.colorScheme.primary.withOpacity(.1)
                      : null,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: theme.colorScheme.surface.withOpacity(.3),
                    width: 1.3,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      for (int i = 0; i < checkBoxValues.length; i++) {
                        checkBoxValues[i] = (i == index) ? true : false;
                      }
                    });
                  },
                  child: Row(
                    children: [
                      Text(
                        bodyList[index],
                        style: theme.textTheme.titleSmall,
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: Checkbox(
                          value: checkBoxValues[index],
                          onChanged: (val) {
                            setState(() {
                              for (int i = 0; i < checkBoxValues.length; i++) {
                                checkBoxValues[i] = (i == index) ? true : false;
                              }
                            });
                          },
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Gap(20),
          DoneCancelButton(onDone: () {
            if (widget.type == ProfileSettingPopUpTypes.privacy) {
            } else if (widget.type == ProfileSettingPopUpTypes.activity ||
                widget.type == ProfileSettingPopUpTypes.notification) {
            } else if (widget.type == ProfileSettingPopUpTypes.language) {
            } else if (widget.type == ProfileSettingPopUpTypes.theme) {
            } else if (widget.type == ProfileSettingPopUpTypes.storyType) {
              int typeSelected = checkBoxValues.indexOf(true);
              if (typeSelected == 0) {
                // text story
                Navigator.pushReplacementNamed(context, kAddTextStoryView);
              } else if (typeSelected == 1) {
                Navigator.pushReplacementNamed(context, kAddMediaStoryView);
              } else {
                Navigator.pushReplacementNamed(context, kAddAudioStoryView);
              }
            }
          }, onCancel: () {
            Navigator.pop(context);
          }),
          const Gap(20),
        ],
      ),
    );
  }
}
