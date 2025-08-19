import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/comments_reactions/data/model/commetn_model.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_state.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/comment_item.dart';

class CommentRepliesWidget extends StatefulWidget {
  CommentRepliesWidget({Key? key, required this.replies, required this.postId, required this.commentId}) : super(key: key);
  List<CommentModel>? replies;
  final String postId;
  final String commentId;

  @override
  State<CommentRepliesWidget> createState() => _CommentRepliesWidgetState();
}

class _CommentRepliesWidgetState extends State<CommentRepliesWidget> {
  bool isFirstShow = true;

  getCommentReplies(String? url) {
    getCommentsReactionsCubit(context).getCommentReplies(postId: widget.postId, commentId: widget.commentId, url: url);
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    final theme = Theme.of(context);
    return BlocBuilder<CommentsReactionsCubit, CommentsReactionsState>(
      builder: (context, state) {
        if (state is CommentRepliesLoadedSuccessfullyState) {
          if (isFirstShow && state.getCommentRepliesModel.data!.comments!.length > 3) {
            widget.replies!.clear();
            widget.replies!.addAll(state.getCommentRepliesModel.data!.comments!);
          }
          return Container(
            margin: const EdgeInsets.only(left: 43),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.replies!.length == 3 ? widget.replies!.length + 1 : widget.replies!.length,
              itemBuilder: (context, subIndex) {
                if (widget.replies != null && widget.replies!.isNotEmpty && subIndex == widget.replies!.length) {
                  return state is LoadingCommentRepliesState
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : Container(
                          margin: const EdgeInsets.only(left: 50, right: 50, bottom: 10),
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: InkWell(
                              onTap: () {
                                getCommentReplies(state.getCommentRepliesModel.data!.nextPageUrl);
                                isFirstShow = false;
                              },
                              child: Text(
                                locale.show_more_replies,
                                style: theme.textTheme.titleSmall!.copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                }
                return CommentWidget(
                  commentModel: widget.replies![subIndex],
                  postId: widget.postId,
                  parentCommentId: widget.commentId,
                );
              },
            ),
          );
        }
        return Container(
          margin: const EdgeInsets.only(left: 43),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.replies!.length == 3 ? widget.replies!.length + 1 : widget.replies!.length,
            itemBuilder: (context, subIndex) {
              if (widget.replies != null && widget.replies!.isNotEmpty && subIndex == widget.replies!.length) {
                return state is LoadingCommentRepliesState
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : Container(
                        margin: const EdgeInsets.only(left: 50, right: 50, bottom: 10),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: InkWell(
                            onTap: () {
                              getCommentReplies(null);
                            },
                            child: Text(
                              locale.show_more_replies,
                              style: theme.textTheme.titleSmall!.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
              }
              return CommentWidget(
                commentModel: widget.replies![subIndex],
                postId: widget.postId,
                parentCommentId: widget.commentId,
              );
            },
          ),
        );
      },
    );
  }
}
