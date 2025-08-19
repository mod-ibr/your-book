import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/validateLink.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import '../../../../../../core/localization/l10n.dart';

class AttachLinkPost extends StatefulWidget {
  const AttachLinkPost({super.key});

  @override
  State<AttachLinkPost> createState() => _AttachLinkPostState();
}

class _AttachLinkPostState extends State<AttachLinkPost> {
  late PostsCubit postsCubit;
  late final TextEditingController linkController;
  final FocusNode linkFocusNode = FocusNode();
  @override
  void initState() {
    postsCubit = getPostsCubit(context);
    linkController = TextEditingController(text: postsCubit.shareLink);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Attach Link
        Text(
          locale.attachLink,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        TextFormFieldCustom(
          hintText: locale.writeLinkHere,
          controller: linkController,
          focusNode: linkFocusNode,
        ),

        const SizedBox(height: 20),

        // Controllers Buttons
        Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                child: ElevatedBtn(
                  title: locale.done,
                  onTap: () => _validate(context),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                child: ElevatedBtn(
                  title: locale.cancel,
                  isFilled: false,
                  onTap: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _validate(context) {
    final locale = getL10n(context);
    if (linkController.text.isEmpty ||
        !validateLink(linkController.text.trim())) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseEnterValidLink,
        dialogType: DialogType.warning,
        btnOkOnPress: () {},
      );
    } else {
      attachLink(context);
    }
  }

  void attachLink(context) {
    postsCubit.attachLink(linkController.text);
    Navigator.pop(context);
  }
}
