import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/data/models/create_user_category_request.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import '../../../../../../core/localization/l10n.dart';

class AddingBookCategory extends StatefulWidget {
  const AddingBookCategory({super.key});

  @override
  State<AddingBookCategory> createState() => _AddingBookCategoryState();
}

class _AddingBookCategoryState extends State<AddingBookCategory> {
  TextEditingController bookCategoryNameController = TextEditingController();
  FocusNode bookCategoryNameFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final BookCubit bookCubit = getBookCubit(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title text
        Text(
          locale.addOtherCategory,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        // TextFiled For new Interest
        TextFormFieldCustom(
          title: "",
          hintText: locale.writeCategoryNameHere,
          controller: bookCategoryNameController,
          focusNode: bookCategoryNameFocusNode,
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
                  onTap: () {
                    if (bookCategoryNameController.text.isNotEmpty) {
                      CreateUserCategoryRequest createUserCategoryRequest =
                          CreateUserCategoryRequest(
                        title: bookCategoryNameController.text,
                      );

                      bookCubit.createUserCategories(
                          createUserCategoryRequest: createUserCategoryRequest);
                    }
                    Navigator.pop(context);
                  },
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
        )
      ],
    );
  }
}
