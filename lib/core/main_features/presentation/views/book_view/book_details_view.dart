import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_request.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/add_new_book.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_memory_tab.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_sub_books_tab.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_viewer_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_card_tile.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';

class BookDetailsView extends StatefulWidget {
  final BookData bookData;
  const BookDetailsView({super.key, required this.bookData});

  @override
  State<BookDetailsView> createState() => _BookDetailsViewState();
}

class _BookDetailsViewState extends State<BookDetailsView>
    with SingleTickerProviderStateMixin {
  late final BookCubit bookCubit;
  late TabController _tabController;
  late final MediaPickerHandler mediaPickerHandler;
  List<HLPickerItem>? selectedMedia;

  late BookData bookData;

  @override
  void initState() {
    super.initState();
    bookData = widget.bookData;
    bookCubit = getBookCubit(context);
    _tabController = TabController(length: 2, vsync: this);
    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler(
      maxSelectedAssets: 6,
      isCroppingEnabled: false,
      mediaType: MediaType.all,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return WillPopScope(
      onWillPop: () async {
        updateData(context);
        return true;
      },
      child: Scaffold(
        appBar: AppBarCustom(
          title: bookData.title,
          automaticallyImplyLeading: true,
          onImplyLeading: () {
            updateData(context);
            Navigator.pop(context);
          },
          height: size.height * 0.1,
          actions: [
            IconButton(
              onPressed: () => addMemory(context),
              icon: const Icon(Icons.add),
            )
          ],
        ),
        body: ViewBody(
          child: Column(
            children: [
              TabBar(
                controller: _tabController,
                physics: const BouncingScrollPhysics(),
                labelColor: theme.colorScheme.onSecondary,
                labelStyle: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
                unselectedLabelColor: theme.colorScheme.surface,
                tabs: [
                  Tab(text: locale.memories),
                  Tab(text: locale.subBooks),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // The Main 'Parent' Book  Media.
                    MemoryTabBook(bookMediaList: bookData.bookMediaList),
                    // List of All Sub books
                    SubBooksTabBook(subBooks: bookData.subBooks)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void updateData(BuildContext context) {
    bookCubit
      ..getBooks()
      ..getUserCategories();
  }

  void addMemory(context) {
    final locale = getL10n(context);
    showBottomSheetCustom(
      context: context,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Add sub book
          BottomSheetCardTile(
            title: locale.addSubBook,
            icon: Icons.book,
            onTap: () async {
              if (context.mounted) {
                Navigator.pop(context);
                showBottomSheetCustom(
                  context: context,
                  child: AddNewBook(parentId: widget.bookData.id),
                );
              }
            },
          ),
          // Add Memory
          BottomSheetCardTile(
            title: locale.addMemory,
            icon: Icons.image_outlined,
            onTap: () async {
              if (context.mounted) {
                Navigator.pop(context);
                mediaPickerHandler.openPicker(context: context).then(
                  (value) {
                    if (value != null) {
                      openSelectedMediaViewer(
                        context: context,
                        mediaList: value,
                        mediaPickerHandler: mediaPickerHandler,
                        onSubmit: (selectedMedia) {
                          for (var media in selectedMedia) {
                            final bool isVideo =
                                MediaPickerHandler.isVideo(media: media);
                            bookCubit.uploadMedia(
                              uploadMediaRequest: UploadMediaRequest(
                                image: !isVideo ? File(media.path) : null,
                                video: isVideo ? File(media.path) : null,
                                bookId: widget.bookData.id,
                              ),
                            );
                          }
                        },
                      );
                    }
                  },
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
