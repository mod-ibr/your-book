// import 'dart:developer';
// import 'dart:io';
// import 'package:flutter/material.dart';

// import 'package:permission_handler/permission_handler.dart';
// import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
// import 'package:yourbook/core/main_features/presentation/views/widgets/nav_bar_card_tile.dart';
// import 'package:yourbook/core/utils/functions/toast_message.dart';
// import '../../localization/l10n.dart';
// import 'bottom_sheet.dart';

// class MediaPicker {
//   File? currentImage;

//   MediaPicker({this.currentImage});

//   void selectMedia(BuildContext context) async {
//     final locale = getL10n(context);
//     Map<Permission, PermissionStatus> statuses = await [
//       Permission.storage,
//       Permission.camera,
//       Permission.photos,
//     ].request();

//     if (statuses[Permission.camera]!.isGranted) {
//       if (context.mounted) {
//         _showSelectMediaPicker(context);
//       }
//     } else {
//       showShortToast(locale.permissionsRejected);
//     }
//     return null;
//   }

//   void _showSelectMediaPicker(BuildContext context) {
//     final locale = getL10n(context);
//     // final ImagePicker picker = ImagePicker();

//     showBottomSheetCustom(
//       context: context,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           NavBarCardTile(
//             title: locale.addMemory,
//             icon: Icons.image_outlined,
//             onTap: () async {
//               if (context.mounted) {
//                 Navigator.pop(context);
//               }
//               // await _imgFromGallery(context: context, picker: picker);
//             },
//           ),
//           NavBarCardTile(
//             title: locale.addMemory,
//             icon: Icons.camera_alt_outlined,
//             onTap: () async {
//               if (context.mounted) {
//                 Navigator.pop(context);
//               }
//               // await _imgFromCamera(context: context, picker: picker);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // Future<void> _imgFromGallery(
//   //     {required BuildContext context, required ImagePicker picker}) async {
//   //   await picker.pickImage(source: ImageSource.gallery, imageQuality: 50).then(
//   //     (value) async {
//   //       if (value != null) {
//   //         await _cropImage(context: context, imgFile: File(value.path));
//   //       }
//   //     },
//   //   );
//   // }

//   // Future<void> _imgFromCamera(
//   //     {required BuildContext context, required ImagePicker picker}) async {
//   //   await picker
//   //       .pickImage(source: ImageSource.camera, imageQuality: 50)
//   //       .then((value) {
//   //     if (value != null) {
//   //       return _cropImage(context: context, imgFile: File(value.path));
//   //     }
//   //   });
//   // }

//   // Future<void> _cropImage(
//   //     {required BuildContext context, required File imgFile}) async {
//   //   final theme = Theme.of(context);
//   //   final locale = getL10n(context);
//   //   final croppedFile = await ImageCropper().cropImage(
//   //       sourcePath: imgFile.path,
//   //       aspectRatioPresets: Platform.isAndroid
//   //           ? [
//   //               CropAspectRatioPreset.square,
//   //               CropAspectRatioPreset.ratio3x2,
//   //               CropAspectRatioPreset.original,
//   //               CropAspectRatioPreset.ratio4x3,
//   //               CropAspectRatioPreset.ratio16x9
//   //             ]
//   //           : [
//   //               CropAspectRatioPreset.original,
//   //               CropAspectRatioPreset.square,
//   //               CropAspectRatioPreset.ratio3x2,
//   //               CropAspectRatioPreset.ratio4x3,
//   //               CropAspectRatioPreset.ratio5x3,
//   //               CropAspectRatioPreset.ratio5x4,
//   //               CropAspectRatioPreset.ratio7x5,
//   //               CropAspectRatioPreset.ratio16x9
//   //             ],
//   //       uiSettings: [
//   //         AndroidUiSettings(
//   //             toolbarTitle: locale.editImage,
//   //             toolbarColor: theme.colorScheme.primary,
//   //             toolbarWidgetColor: theme.colorScheme.onPrimary,
//   //             activeControlsWidgetColor: theme.colorScheme.error,
//   //             backgroundColor: theme.colorScheme.background,
//   //             initAspectRatio: CropAspectRatioPreset.original,
//   //             lockAspectRatio: false),
//   //         IOSUiSettings(
//   //           title: locale.editImage,
//   //         ),
//   //       ]);
//   //   if (croppedFile != null) {
//   //     // imageCache.clear();
//   //     log("Done Before from image picker");

//   //     if (context.mounted) {
//   //       final BookCubit bookCubit = getBookCubit(context);

//   //       bookCubit.setMediaFile(
//   //         mediaFile: File(croppedFile.path),
//   //       );
//   //       log("Done After from image picker");
//   //     }
//   //   }
//   // }
// }
