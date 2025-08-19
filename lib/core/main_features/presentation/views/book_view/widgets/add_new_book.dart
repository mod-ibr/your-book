import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/data/models/create_new_book_request.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_privacy_radio_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/choose_book_category.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import '../../../../../../core/localization/l10n.dart';

class AddNewBook extends StatefulWidget {
  final int? parentId;
  const AddNewBook({super.key, this.parentId});

  @override
  State<AddNewBook> createState() => _AddNewBookState();
}

class _AddNewBookState extends State<AddNewBook> {
  final bookNameController = TextEditingController();
  final FocusNode bookNameFocusNode = FocusNode();
  @override
  void initState() {
    // Reset the adding book initial values
    getBookCubit(context).resetAddingBookValues();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    final BookCubit bookCubit = getBookCubit(context);

    return BlocBuilder<BookCubit, BookState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book name
            Text(
              locale.bookName,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            TextFormFieldCustom(
              hintText: locale.writeBookNameHere,
              controller: bookNameController,
              focusNode: bookNameFocusNode,
            ),

            const SizedBox(height: 20),
            // Book Category
            Text(
              locale.bookCategory,
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            BottomSheetField(
              hint: locale.chooseCategory,
              data: bookCubit.getBookCategoryName ?? "",
              onTap: () => showBottomSheetCustom(
                context: context,
                child: const ChooseBookCategory(),
              ),
            ),
            const SizedBox(height: 20),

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
                bookPrivacyGroupValue: PrivacyGroupValue.private),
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
    final BookCubit bookCubit = getBookCubit(context);
    bookCubit.setBookName = bookNameController.text;
    if (bookCubit.getBookName == null ||
        bookCubit.getBookName!.isEmpty ||
        bookCubit.bookPrivacyGroupValue == null ||
        bookCubit.getBookCategoryIndex == null) {
      showAwesomeDialog(
        context,
        title: locale.warning,
        content: locale.pleaseFillData,
        dialogType: DialogType.warning,
        btnOkOnPress: () {},
      );
    } else {
      createNewBook(context);
    }
  }

  void createNewBook(context) {
    final BookCubit bookCubit = getBookCubit(context);
    CreateNewBookRequest createNewBookRequest = CreateNewBookRequest(
      title: bookCubit.getBookName,
      privacy: bookCubit.bookPrivacyGroupValue,
      categoryId: bookCubit.getBookCategoryIndex,
      description: "",
      parentId: widget.parentId,
    );
    Navigator.pop(context);

    bookCubit.createNewBook(createNewBookRequest: createNewBookRequest);
  }
}
