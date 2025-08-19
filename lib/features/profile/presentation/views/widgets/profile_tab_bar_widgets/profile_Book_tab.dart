import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_tab_bar_widgets/profile_book_card.dart';
import '../../../../../../core/main_features/data/models/list_books_response/book_data.dart';

class ProfileBookTab extends StatelessWidget {
  const ProfileBookTab({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final BookCubit bookCubit = getBookCubit(context);
    List<BookData>? booksData =
        bookCubit.listBooksResponse!.booksData?.booksData;

    return (booksData == null || booksData.isEmpty)
        ? Center(
            child: Text(locale.noBooksYet),
          )
        : GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8.0,
              crossAxisSpacing: 8.0,
              childAspectRatio: 0.5,
            ),
            padding: const EdgeInsets.all(8.0),
            itemCount: booksData.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    kBookDetailsView,
                    arguments: booksData[index],
                  );
                },
                child: ProfileBookCard(
                  bookData: booksData[index],
                ),
              );
            },
          );
  }
}
