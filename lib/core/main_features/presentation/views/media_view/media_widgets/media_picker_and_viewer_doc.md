# Media Picker and viewer

<details>
  <summary>Used Packages.</summary>

- hl_image_picker
- photo_view
- chewie
- video_player
</details>

**Note: Don't forget to handle the localization.**

<details>
  <summary>How to Pick the media?</summary>

you can pick images and/or videos using "hl_image_picker" by adjusting the constructor of our MediaPickerHandler class as you like.

##### Steps:

1. Create a new instance from `MediaPickerHandler` in your stateful widget class, and adjust constructor as you like. And also create a variable of type File called `selectedMedia` to hold the picked image.
   **Note :** Make the Variable `selectedMedia` of type `File` or `List<File>` based on the number of picked media and based on your use case.
   **Note :** The Picked Media will be a type of `HLPickerItem`.

```dart
  late final MediaPickerHandler mediaPickerHandler;
  File? selectedMedia;

  @override
  void initState() {
    // Init Media Picker handler
    mediaPickerHandler = MediaPickerHandler();
    super.initState();
  }

```

2.  To pick a single media :

```dart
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
```

3.  To pick a Multiple media :

```dart
Future _pickMedia() async {
    await mediaPickerHandler.openPicker(context: context).then((value) {
      if (value != null && value.isNotEmpty) {
        // Loop over the selected values to convert them to a File type and then
        // store them to the List<Files> selectedMedia  variable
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
```

4.  To crop an Image it should be of type `HLPickerItem`:
    when you have a list of media and you just want to crop one of them so pass the index of the desired media like the following example :

```dart
void _handleCropMedia(int index) async {
    mediaList[index] = await widget.mediaPickerHandler
            .openCropper(imagePath: mediaList[index].path, context: context) ??
        mediaList[index];
    setState(() {});
  }
```

</details>
<details>
  <summary>How to Preview the media?</summary>

we made an abstract class called `MediaViewerHandler` that contains some functions to handle previewing media eg. `openSingleMediaViewer`, `openMultipleMediaViewer`, `openSelectedMediaViewer`.

1. `openSingleMediaViewer` : This is to preview just one media either image or video.

   ![Preview](https://user-images.githubusercontent.com/6718144/56463745-45ec0380-63b0-11e9-8e56-0dba5deabb1a.gif)

```dart
 MediaViewerHandler.openSingleMediaViewer(
    context: context,
    imageFile: File(selectedMedia.path),
  );
```

2. `openMultipleMediaViewer` : This is to preview the tapped image and you can slide left and right to see the rest media.

   ![Preview](https://user-images.githubusercontent.com/6718144/56463769-e93d1880-63b0-11e9-8586-55827c95b89c.gif)

```dart
MediaViewerHandler.openMultipleMediaViewer(
  context: context,
  index: index,
  mediaList: mediaList,
),
```

3. `openSelectedMediaViewer` : This is for previewing the media in grid view like a mobile gallery.

<img src="Screenshot_1707602485.png" alt="Alt text" width="300" height="600">

```dart
MediaViewerHandler.openSelectedMediaViewer(
      context: context,
      mediaList: mediaList,
      mediaPickerHandler: mediaPickerHandler,
      onSubmit: (mediaList) => setState(() => selectedMedia = mediaList),
    );
```

  </details>

Regards,

Likander & Mod-ibr
