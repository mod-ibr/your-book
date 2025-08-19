import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_privacy_radio_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import '../../../../../../core/localization/l10n.dart';

class StoryPrivacy extends StatefulWidget {
  final void Function(PrivacyGroupValue privacy) onDone;

  const StoryPrivacy({super.key, required this.onDone});

  @override
  State<StoryPrivacy> createState() => _StoryPrivacyState();
}

class _StoryPrivacyState extends State<StoryPrivacy> {
  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return BlocBuilder<BookCubit, BookState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Privacy Radio List
            Text(
              locale.privacy,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            BookPrivacyRadioBtn(
                title: locale.public,
                bookPrivacyGroupValue: PrivacyGroupValue.public),
            BookPrivacyRadioBtn(
              title: locale.private,
              bookPrivacyGroupValue: PrivacyGroupValue.private,
            ),
            BookPrivacyRadioBtn(
                title: locale.friends,
                bookPrivacyGroupValue: PrivacyGroupValue.friends),
            const SizedBox(height: 20),

            // Controllers Buttons
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.04),
                    child: ElevatedBtn(
                      title: locale.done,
                      onTap: () => _validate(context),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: size.width * 0.04),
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
      },
    );
  }

  void _validate(context) {
    final locale = getL10n(context);
    final privacy = getBookCubit(context).bookPrivacyGroupValue;
    if (privacy == null) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseFillData,
        dialogType: DialogType.warning,
        btnOkOnPress: () {},
      );
    } else {
      widget.onDone(privacy);
    }
  }
}
