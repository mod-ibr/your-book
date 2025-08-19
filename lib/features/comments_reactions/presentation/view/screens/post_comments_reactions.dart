import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/dialogs.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/core/utils/functions/post_helper.dart';
import 'package:yourbook/features/comments_reactions/data/model/commetn_model.dart';
import 'package:yourbook/features/comments_reactions/data/model/get_all_comments/get_all_comments_reponse_model.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_state.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/add_comment.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/comment_item.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/comment_replies.dart';
import 'package:yourbook/features/posts/data/model/post.dart';

class PostCommentsReactionsScreen extends StatefulWidget {
  const PostCommentsReactionsScreen({Key? key, required this.postModel})
      : super(key: key);
  final Post postModel;

  @override
  State<PostCommentsReactionsScreen> createState() =>
      _PostCommentsReactionsScreenScreenState();
}

class _PostCommentsReactionsScreenScreenState
    extends State<PostCommentsReactionsScreen> {
  final ScrollController scrollController = ScrollController();
  List<CommentModel> comments = [];
  bool showMoreComments = false;
  String reactionCount = '';
  late GetAllCommentsResponseModel getAllCommentsResponseModel;

  getAllComments() {
    getCommentsReactionsCubit(context)
        .getAllComments(postId: "${widget.postModel.id}")
        .then((value) {
      comments.addAll(value);
    });
  }

  void _scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange) {
      loadMoreData();
    }
  }

  void loadMoreData() async {
    if (getAllCommentsResponseModel.data.nextPageUrl != null) {
      getCommentsReactionsCubit(context).getAllComments(
        postId: "${widget.postModel.id}",
        url: getAllCommentsResponseModel.data.nextPageUrl,
      );
    }
  }

  @override
  void initState() {
    getAllComments();
    reactionCount =
        PostHelper.getReactionCount(widget.postModel.reactionSummary ?? []);
    scrollController.addListener(_scrollListener);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Container(
      height: MediaQuery.of(context).size.height - 120,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 40),
      child: Scaffold(
        backgroundColor: theme.colorScheme.background,
        resizeToAvoidBottomInset: true,
        body: DefaultTextStyle(
          style: theme.textTheme.bodyLarge!
              .copyWith(fontSize: 14, color: theme.colorScheme.onSurface),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // likes record
              Row(
                children: [
                  if (reactionCount.isNotEmpty)
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, kReactionsView,
                            arguments: {
                              "reactedId": widget.postModel.id.toString(),
                              "reactions":
                                  widget.postModel.reactionSummary ?? [],
                            });
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: SvgPicture.asset(AssetsIcons.like),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            reactionCount,
                            style: theme.textTheme.bodyLarge,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                  const Spacer(),
                  // shares
                  Text('134 ${locale.shares}'),
                ],
              ),
              const SizedBox(height: 20),
              BlocConsumer<CommentsReactionsCubit, CommentsReactionsState>(
                listener: _handleErrorState,
                buildWhen: (oldState, newState) =>
                    newState is LoadingAllCommentsState ||
                    newState is AllCommentsLoadedSuccessfullyState,
                builder: (context, state) {
                  if (state is LoadingAllCommentsState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is AllCommentsLoadedSuccessfullyState) {
                    getAllCommentsResponseModel =
                        state.getAllCommentsResponseModel;
                    return comments.isEmpty
                        ? Expanded(
                            child: Center(
                              child: Text(
                                locale.no_comments_available,
                                style: theme.textTheme.headlineSmall!.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                        : Expanded(
                            child: ListView.builder(
                              controller: scrollController,
                              shrinkWrap: true,
                              keyboardDismissBehavior:
                                  ScrollViewKeyboardDismissBehavior.onDrag,
                              itemCount: comments.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    CommentWidget(
                                      commentModel: comments[index],
                                      postId: widget.postModel.id.toString(),
                                    ),
                                    if (comments[index].children != null &&
                                        comments[index].children!.isNotEmpty &&
                                        !showMoreComments)
                                      Container(
                                        margin: const EdgeInsets.only(
                                            left: 50, right: 50, bottom: 10),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional.centerStart,
                                          child: InkWell(
                                            onTap: () {
                                              setState(() {
                                                showMoreComments = true;
                                              });
                                            },
                                            child: Text(
                                              locale.show_more_replies,
                                              style: theme.textTheme.titleSmall!
                                                  .copyWith(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    if (showMoreComments)
                                      CommentRepliesWidget(
                                        replies: comments[index].children,
                                        postId: widget.postModel.id.toString(),
                                        commentId:
                                            comments[index].id.toString(),
                                      ),
                                  ],
                                );
                              },
                            ),
                          );
                  }
                  return Container();
                },
              ),
              const SizedBox(height: 20),
              AddCommentWidget(
                postId: widget.postModel.id.toString(),
              ),
              const SizedBox(
                height: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  _handleErrorState(BuildContext context, CommentsReactionsState state) {
    final locale = getL10n(context);
    if (state is CommentsErrorState) {
      String errorMessage = mapFailureToMessage(state.failure, context);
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
