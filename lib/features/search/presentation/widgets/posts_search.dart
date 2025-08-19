import 'package:flutter/material.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/Author.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_card_widget.dart';

class PostsSearchBuilder extends StatelessWidget {
  const PostsSearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      PostCardWidget(
        post: Post(
          id: 23,
          content: "i have some books if anyone need to read it, contact me",
          createdAt: "2024-03-10T17:54:17.000000Z",
          author: Author.fromJson({
            "id": 5762,
            "name": "Mohamed A. Hassan",
            "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
          }),
        ),
      ),
      PostCardWidget(
        post: Post(
          id: 23,
          content: "i have some books if anyone need to read it, contact me",
          createdAt: "2024-03-10T17:54:17.000000Z",
          author: Author.fromJson({
            "id": 5762,
            "name": "Mohamed A. Hassan",
            "avatar": "https://dev.yoursbooks.com/storage/avatars/avatar.png"
          }),
        ),
      ),
    ]);
  }
}
