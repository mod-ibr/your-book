import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/adding_book_category.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/error_custom_widget.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import '../../../../../../core/localization/l10n.dart';

class ChooseBookCategory extends StatelessWidget {
  const ChooseBookCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final BookCubit bookCubit = getBookCubit(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title text
        Text(
          locale.chooseCategory,
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 20),

        //  Showing User Categories
        BlocConsumer<BookCubit, BookState>(
          listener: (context, state) {
            if (state is CreateUserCategoriesSuccess) {
              bookCubit.getUserCategories();
            }
          },
          builder: (context, state) {
            if (state is BookLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is BookFailure) {
              String errorMessage =
                  mapFailureToMessage(state.failure!, context);

              return ErrorCustomWidget(
                title: locale.error,
                error: errorMessage,
              );
            }
            if (bookCubit.userCategories == null ||
                bookCubit.userCategories!.categories == null ||
                bookCubit.userCategories!.categories!.isEmpty) {
              return Center(
                child: Text(locale.noCategories),
              );
            }
            return Column(
              children: [
                ...List.generate(
                  bookCubit.userCategories!.categories!.length,
                  (index) {
                    String bookCategoryName = bookCubit
                        .userCategories!.categories![index].title
                        .toString();
                    int bookCategoryIndex =
                        bookCubit.userCategories!.categories![index].id!;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Card(
                        color:
                            (bookCategoryName == bookCubit.getBookCategoryName)
                                ? theme.colorScheme.shadow
                                : theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: theme.colorScheme.primary,
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                        elevation: 5.0,
                        child: ListTile(
                          minVerticalPadding: 8,
                          title: Text(
                            bookCubit.userCategories!.categories![index].title
                                .toString(),
                          ),
                          onTap: () {
                            bookCubit.setBookCategoryIndex = bookCategoryIndex;
                            bookCubit.setBookCategoryName = bookCategoryName;
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),

        //Add New Book Category
        InkWell(
          onTap: () => showBottomSheetCustom(
              context: context, child: const AddingBookCategory()),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline_outlined,
                  color: theme.colorScheme.secondary,
                ),
                const SizedBox(width: 10),
                Text(
                  locale.addOtherCategory,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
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
        ),
      ],
    );
  }
}
