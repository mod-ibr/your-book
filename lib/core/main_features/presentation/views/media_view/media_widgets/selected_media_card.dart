import 'dart:io';
import 'package:flutter/material.dart';

import '../media_handler/media_picker_handler.dart';

class SelectedMediaCard extends StatefulWidget {
  final File placeholderImage;
  final File mediaFile;
  final bool isVideo;
  final int index;
  final VoidCallback? cropMedia;
  final VoidCallback deleteMedia;
  const SelectedMediaCard({
    super.key,
    required this.placeholderImage,
    required this.mediaFile,
    required this.isVideo,
    required this.index,
    this.cropMedia,
    required this.deleteMedia,
  });

  @override
  State<SelectedMediaCard> createState() => _SelectedMediaCardState();
}

class _SelectedMediaCardState extends State<SelectedMediaCard> {
  late final MediaPickerHandler mediaPickerHandler;
  @override
  void initState() {
// Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 6,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              margin: const EdgeInsets.all(2),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.file(
                widget.placeholderImage,
                fit: BoxFit.cover,
              ),
            ),
          ),
          PositionedDirectional(
            bottom: 10,
            end: 10,
            child: Row(
              children: [
                if (widget.cropMedia != null)
                  Visibility(
                    visible: !widget.isVideo,
                    child: InkWell(
                      onTap: widget.cropMedia,
                      child: Container(
                        height: size.width * 0.09,
                        width: size.width * 0.09,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.background,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          Icons.edit,
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(width: 14),
                InkWell(
                  onTap: widget.deleteMedia,
                  child: Container(
                    height: size.width * 0.09,
                    width: size.width * 0.09,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.background,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(
                      Icons.delete,
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
