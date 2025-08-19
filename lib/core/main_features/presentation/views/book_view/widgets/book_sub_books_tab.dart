import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/empty_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_tab_bar_widgets/profile_book_card.dart';

class SubBooksTabBook extends StatefulWidget {
  final List<BookData>? subBooks;
  const SubBooksTabBook({super.key, required this.subBooks});

  @override
  State<SubBooksTabBook> createState() => _SubBooksTabBookState();
}

class _SubBooksTabBookState extends State<SubBooksTabBook> {
  List<BookData> subBooks = [];
  @override
  void initState() {
    subBooks = widget.subBooks ?? subBooks;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final bookCubit = getBookCubit(context);
    final locale = getL10n(context);
    return BlocConsumer<BookCubit, BookState>(
      listener: _bookCubitListenerHandler,
      builder: (context, state) {
        log('Builder state from Book Sub Book Tab : $state');

        if (state is BookLoading) {
          return const LoadingWidget();
        }

        return (widget.subBooks == null || widget.subBooks!.isEmpty)
            ? EmptyWidget(
                label: locale.noSubBooksInBook,
              )
            : SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8.0,
                        crossAxisSpacing: 8.0,
                        childAspectRatio: 0.5,
                      ),
                      padding: const EdgeInsets.all(8.0),
                      itemCount: widget.subBooks!.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            bookCubit.getBookDataById(
                                bookId: widget.subBooks![index].id!);
                          },
                          child: ProfileBookCard(
                            bookData: widget.subBooks![index],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
      },
    );
  }

  _bookCubitListenerHandler(BuildContext context, BookState state) {
    log('Listener state from Book Sub Book Tab : $state');

    if (state is CreateNewSubBookSuccess &&
        state.createNewBookResponse.data != null) {
      subBooks.add(state.createNewBookResponse.data!);
    } else if (state is GetBookDataByIdSuccess) {
      Navigator.pushNamed(
        context,
        kSubBookDetailsView,
        arguments: state.showBookResponse.bookData,
      );
    }
  }
}
