import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hl_image_picker/hl_image_picker.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';
import 'package:yourbook/core/main_features/data/models/upload_media_request.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/widgets/book_memory_tab.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_viewer_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';

class SubBookDetailsView extends StatefulWidget {
  final BookData bookData;
  const SubBookDetailsView({super.key, required this.bookData});

  @override
  State<SubBookDetailsView> createState() => _SubBookDetailsViewState();
}

class _SubBookDetailsViewState extends State<SubBookDetailsView> {
  late final BookCubit bookCubit;
  late final MediaPickerHandler mediaPickerHandler;
  List<HLPickerItem>? selectedMedia;

  @override
  void initState() {
    super.initState();
    bookCubit = getBookCubit(context);
    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler(
        maxSelectedAssets: 6,
        isCroppingEnabled: false,
        mediaType: MediaType.all);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return WillPopScope(
      onWillPop: () async {
        // updateData(context);
        return true;
      },
      child: Scaffold(
        appBar: AppBarCustom(
          title: widget.bookData.title,
          automaticallyImplyLeading: true,
          onImplyLeading: () {
            // updateData(context);
            Navigator.pop(context);
          },
          height: size.height * 0.1,
          actions: [
            IconButton(
              onPressed: pickMedia,
              icon: const Icon(Icons.add),
            )
          ],
        ),
        body: ViewBody(
          child: MemoryTabBook(bookMediaList: widget.bookData.bookMediaList),
        ),
      ),
    );
  }

  void pickMedia() async {
    if (context.mounted) {
      mediaPickerHandler.openPicker(context: context).then(
        (value) {
          if (value != null) {
            openSelectedMediaViewer(
              context: context,
              mediaList: value,
              mediaPickerHandler: mediaPickerHandler,
              onSubmit: (selectedMedia) {
                for (var media in selectedMedia) {
                  final bool isVideo = MediaPickerHandler.isVideo(media: media);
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
  }
}
