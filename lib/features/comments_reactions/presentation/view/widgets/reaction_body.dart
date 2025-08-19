import 'package:flutter/material.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/reaction_user_item.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/user_reaction_model.dart';

class ReactionBodyWidget extends StatefulWidget {
  const ReactionBodyWidget({Key? key,required this.reactions}) : super(key: key);

  final List<UserReaction> reactions ;

  @override
  State<ReactionBodyWidget> createState() => _ReactionBodyWidgetState();
}

class _ReactionBodyWidgetState extends State<ReactionBodyWidget> {

  final ScrollController scrollController = ScrollController();

  void _scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent && !scrollController.position.outOfRange) {
      getReactions();
    }
  }

  getReactions() {
    // String? token = getAuthCubit(context).getToken();
    // if (token == null) {
    //   showCustomDialog(
    //     context: context,
    //     dialogType: DialogType.error,
    //     title: "have_to_login_first".tr(),
    //   );
    // } else {
    //   Map<String, dynamic> data = {
    //     "reactable_type": widget.reactedType.name,
    //     "reactable_id": widget.reactedId,
    //     "reaction": widget.reactionType == "all" ? '' : widget.reactionType,
    //   };
    //   getReactionCubit(context).listReactions(reactionRequestModel: ReactionRequestModel.fromJson(data), token: token);
    // }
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
    return ListView.builder(
            controller: scrollController,
            itemCount: widget.reactions.length,
            itemBuilder: (context, index) => ReactionUserItem(
              userReaction: widget.reactions[index],
            ),
          );
   /* return BlocBuilder<CommentsCubit, CommentsState>(
      buildWhen: (oldState,newState)=> newState is CommentReactionsLoadedSuccessfullyState,
      builder: (context, state) {
        if (state is LoadingCommentReactionsState && allReactions.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is CommentReactionsLoadedSuccessfullyState) {
          // allReactions.addAll(state.listReactionsResponseModel.reactions!);
          return ListView.builder(
            controller: scrollController,
            itemCount: allReactions.length,
            itemBuilder: (context, index) => ReactionUserItem(
              reaction: allReactions[index],
              showReactionIcon: true,
            ),
          );
        }
        return Container();
      },
    );*/
  }
}