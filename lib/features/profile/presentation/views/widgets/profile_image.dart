import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_picker_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_handler/media_viewer_handler.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_card_tile.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import '../../manager/profile_cubit/profile_cubit.dart';

class ProfileImage extends StatefulWidget {
  final bool isToEdit;
  final double? radius;
  const ProfileImage({
    super.key,
    this.radius,
    this.isToEdit = true,
  });

  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  late final MediaPickerHandler mediaPickerHandler;
  late final ProfileCubit profileCubit;

  File? selectedMedia;
  @override
  void initState() {
    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler();
    profileCubit = getProfileCubit(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final double radius = widget.radius ?? size.width * 0.34;
    return SizedBox(
      height: radius,
      width: radius,
      child: GestureDetector(
        onTap: () => onTap(context),
        child: Stack(
          children: [
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                if (state is ProfileLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Card(
                  color: theme.colorScheme.onPrimary,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2 * radius)),
                  child: Container(
                    height: radius,
                    width: radius,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onPrimary,
                      borderRadius: BorderRadius.circular(2 * radius),
                    ),
                    margin: EdgeInsets.all(
                      widget.radius != null ? widget.radius! * 0.024 : 8,
                    ),
                    child: profileCubit.profileImageFile != null
                        ? Image.file(
                            profileCubit.profileImageFile!,
                            fit: BoxFit.cover,
                          )
                        : (profileCubit.userGeneralInfo != null)
                            ? CachedImageUrlCircle(
                                radius: radius,
                                imgUrl: profileCubit.userGeneralInfo!
                                        .userGeneralInfo!.avatar ??
                                    "")
                            : Icon(Icons.person,
                                size: widget.radius != null
                                    ? widget.radius! * 0.6
                                    : size.width * 0.25,
                                color: theme.colorScheme.secondary),
                  ),
                );
              },
            ),
            if (widget.isToEdit)
              Align(
                alignment: AlignmentDirectional.bottomEnd,
                child: SvgPicture.asset(
                  AssetsIcons.edit,
                  fit: BoxFit.cover,
                  width: size.width * 0.11,
                  colorFilter: ColorFilter.mode(
                    theme.colorScheme.outline,
                    BlendMode.srcIn,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void onTap(BuildContext context) {
    if (widget.isToEdit) {
      // Edit Image <------------
      _showProfileImagePicker();
    } else {
      // Preview image
      _previewImage();
    }
  }

  void _showProfileImagePicker() {
    final locale = getL10n(context);

    showBottomSheetCustom(
      context: context,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // To pick a profile image
          BottomSheetCardTile(
            title: locale.selectImage,
            icon: Icons.image_outlined,
            onTap: () async {
              Navigator.pop(context);
              _pickMedia();
            },
          ),
          // To Preview the profile image
          BottomSheetCardTile(
            title: locale.previewProfileImage,
            icon: Icons.image_search_outlined,
            onTap: () {
              if (context.mounted) {
                Navigator.pop(context);
                _previewImage();
              }
            },
          ),
          BottomSheetCardTile(
            title: locale.deleteProfileImage,
            icon: Icons.image_not_supported_outlined,
            isToRemove: true,
            onTap: () {
              // TODO : Delete the Current Image
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Future _pickMedia() async {
    await mediaPickerHandler.openPicker(context: context).then((value) {
      if (value != null && value.isNotEmpty) {
        setState(() {
          selectedMedia = File(value.first.path);
        });
        //* Saving to cubit #########
        profileCubit.setProfileImage(
          profileImageFile: selectedMedia,
        );
      }
    });
  }

  void _previewImage() {
    /// Preview the profile image if the image is from server 'avatar' or picked image.
    /// The priority of the viewed image is for the picked one 'selectedMedia'.
    String? avatar = profileCubit.userGeneralInfo!.userGeneralInfo!.avatar;
    if (selectedMedia != null) {
      openSingleMediaViewer(
        context: context,
        mediaSort: MediaSort.image,
        imageFile: selectedMedia,
      );
    } else if (avatar != null && avatar.isNotEmpty) {
      openSingleMediaViewer(
        context: context,
        mediaSort: MediaSort.image,
        mediaUrl: profileCubit.userGeneralInfo!.userGeneralInfo!.avatar,
      );
    }
  }
}
