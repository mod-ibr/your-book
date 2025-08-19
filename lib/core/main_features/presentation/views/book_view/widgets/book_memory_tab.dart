import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/data/models/list_media_response/media_data.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_media_card.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_viewer.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/empty_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/utils/functions/toast_message.dart';

class MemoryTabBook extends StatefulWidget {
  final List<MediaData>? bookMediaList;
  const MemoryTabBook({super.key, required this.bookMediaList});

  @override
  State<MemoryTabBook> createState() => _MemoryTabBookState();
}

class _MemoryTabBookState extends State<MemoryTabBook> {
  List<MediaData> bookMediaList = [];
  @override
  void initState() {
    log("Hiiii Frooooom");
    bookMediaList = widget.bookMediaList ?? bookMediaList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);

    return BlocConsumer<BookCubit, BookState>(
      listener: _bookCubitListenerHandler,
      builder: (context, state) {
        log('Builder state from Book Memory tab is : $state');

        if (state is BookLoading) {
          return const LoadingWidget();
        }

        return (widget.bookMediaList == null || widget.bookMediaList!.isEmpty)
            ? EmptyWidget(
                label: locale.noMemoryInBook,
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
                      itemCount: widget.bookMediaList!.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => _openMediaViewer(
                            context: context,
                            index: index,
                            bookMediaList: widget.bookMediaList!,
                          ),
                          child: MediaCardBook(
                              bookMedia: widget.bookMediaList![index]),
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
    log('Listener state from Book Memory tab is : $state');
    final locale = getL10n(context);
    if (state is UploadMediaSuccess) {
      showShortToast(locale.mediaUploadedSuccessfully);
      bookMediaList.add(state.uploadMediaResponse.mediaData!.first);
    }
  }

  void _openMediaViewer({
    required BuildContext context,
    required int index,
    required List<MediaData>? bookMediaList,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MediaViewer(
          initialIndex: index,
          mediaViewerData: List.generate(
            bookMediaList!.length,
            (index) => MediaViewerData(
              mediaSort: MediaSort
                  .image, // TODO : Ask the Backend to return the sort of each media if it image, video, or audio.
              mediaUrl: bookMediaList[index].originalUrl,
            ),
          ),
        ),
      ),
    );
  }
}
