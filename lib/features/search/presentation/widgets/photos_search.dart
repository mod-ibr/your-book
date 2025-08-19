import 'package:flutter/material.dart';

class PhotosSearchBuilder extends StatelessWidget {
  const PhotosSearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> images = [
      'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male20161086411154694.jpg',
      'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male1085005564484.jpg',
      'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male1084743235810.jpg',
      'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male1085323719085.jpg',
      'https://fakeperson-face.oss-us-west-1.aliyuncs.com/Face/male/male2014108615530213.jpg'
    ];
    // final theme = Theme.of(context);
    // final size = MediaQuery.sizeOf(context);
    return GridView.builder(
      itemCount: images.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {},
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(images[index])),
        );
      },
    );
  }
}
