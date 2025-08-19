import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/posts/data/model/get_my_posts_response/Data.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_card_widget.dart';

class PostListWidget extends StatefulWidget {
  const PostListWidget({Key? key}) : super(key: key);

  @override
  State<PostListWidget> createState() => _PostListWidgetState();
}

class _PostListWidgetState extends State<PostListWidget> {
  final ScrollController scrollController = ScrollController();
  late Data getMyPostsResponseData ;
  List<Post> myPosts = [];
  void _scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange) {
      loadMoreData();
    }
  }

  void loadMoreData() async {
    if (getMyPostsResponseData.nextPageUrl != null) {
      await getPostsCubit(context).getMyPosts(
        url: getMyPostsResponseData.nextPageUrl,
      );
    }
  }

  @override
  void initState() {
    scrollController.addListener(_scrollListener);
    super.initState();
  }
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostsCubit, PostState>(
      listener: _handleErrorState,
      buildWhen: (oldState,newState)
      => newState is MyPostsIsLoadedState || newState is LoadingMyPostsState,
      builder: (context, state) {
        if (state is LoadingMyPostsState) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is MyPostsIsLoadedState) {
          getMyPostsResponseData = state.getMyPostsResponseModel.data!;
          myPosts.addAll( getMyPostsResponseData.posts!);
          return ListView.builder(
            scrollDirection: Axis.vertical,
            controller: scrollController,
            itemCount: myPosts.length,
            itemBuilder: (context, index) => PostCardWidget(post: myPosts[index],),
          );
        }
        return Container();
      },
    );
  }

  _handleErrorState(BuildContext context, PostState state) {
    final locale = getL10n(context);
    if (state is PostsFailure) {
      String errorMessage = mapFailureToMessage(state.failure!, context);
      showAwesomeDialog(
        context,
        title: locale.error,
        content: errorMessage,
        dialogType: DialogType.error,
        btnOkOnPress: () {},
      );
    }
  }
}
