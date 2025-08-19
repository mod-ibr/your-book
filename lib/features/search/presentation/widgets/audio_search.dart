import 'package:flutter/material.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_card_widget.dart';

class AudiosSearchBuilder extends StatelessWidget {
  const AudiosSearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      PostCardWidget(
        post: Post(
          id: 23,
          content: "i have some books if anyone need to read it, contact me",
          createdAt: "2024-03-10T17:54:17.000000Z",
        ),
      ),
      PostCardWidget(
        post: Post(
          id: 23,
          content: "i have some books if anyone need to read it, contact me",
          createdAt: "2024-03-10T17:54:17.000000Z",
        ),
      ),
    ]);
  }
}
