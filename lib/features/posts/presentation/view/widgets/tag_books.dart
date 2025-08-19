import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

import '../../../../../../core/localization/l10n.dart';
import '../../../../../core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import '../../manager/posts_cubit/posts_cubit.dart';

class TagBooksPost extends StatefulWidget {
  const TagBooksPost({super.key});

  @override
  State<TagBooksPost> createState() => _TagBooksPostState();
}

class _TagBooksPostState extends State<TagBooksPost> {
  late final TextEditingController linkController;
  late final PostsCubit postsCubit;
  final FocusNode linkFocusNode = FocusNode();
  @override
  void initState() {
    postsCubit = getPostsCubit(context);
    getBookCubit(context).getBooks();
    linkController = TextEditingController(text: '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);

    return BlocBuilder<BookCubit, BookState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tag Books',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              TextFormFieldCustom(
                hintText: locale.search,
                controller: linkController,
                focusNode: linkFocusNode,
              ),
              const SizedBox(height: 20),
              if (state is GetBooksSuccess) ...{
                SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        // controller: scrollController,
                        itemCount: state
                            .listBooksResponse.booksData!.booksData?.length,
                        itemBuilder: (context, index) {
                          var book = state
                              .listBooksResponse.booksData?.booksData?[index];
                          return ListTile(
                            onTap: () {
                              postsCubit.taggedBooks.add(book!);
                              setState(() {});
                              Navigator.pop(context);
                            },
                            horizontalTitleGap: 10,
                            title: Text(book?.title ?? ' '),
                          );
                        })),
              }
            ],
          ),
        );
      },
    );
  }

  // void _validate(context) {
  //   final locale = getL10n(context);
  //   if (linkController.text.isEmpty ||
  //       !validateLink(linkController.text.trim())) {
  //     showAwesomeDialog(
  //       context,
  //       title: locale.warning,
  //       content: locale.pleaseEnterValidLink,
  //       dialogType: DialogType.warning,
  //       btnOkOnPress: () {},
  //     );
  //   } else {
  //     attachLink(context);
  //   }
  // }
}
