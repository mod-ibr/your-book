import 'package:flutter/material.dart';
import 'package:flutter_reaction_button/flutter_reaction_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';

class LikeButtonReactions extends StatefulWidget {
  LikeButtonReactions({
    Key? key,
    this.showEmoji = true,
    required this.context,
    this.textStyle,
    this.showText = true,
    this.text,
    this.isMessageReact = false,
    this.initialEmojiValue,
    required this.reactedId,
    required this.reactedType,
    this.postCommentId,
  }) : super(key: key);

  final bool showEmoji;
  final BuildContext context;
  final TextStyle? textStyle;
  final bool showText;
  final bool isMessageReact;
  final String? initialEmojiValue;
  final String reactedId;
  final ReactedType reactedType;
  final String? postCommentId;
  String ? text ;

  @override
  State<LikeButtonReactions> createState() => _LikeButtonReactionsState();
}

class _LikeButtonReactionsState extends State<LikeButtonReactions> {
  late EmojiValues emojiValue;

  Widget emoji = SvgPicture.asset(AssetsIcons.like);
  bool isLiked = false;

  Color getLikeButtonColored() {
    switch (emojiValue) {
      case EmojiValues.initial:
        return isLiked ? Colors.blue : Theme.of(widget.context).colorScheme.onSurface;
      case EmojiValues.like:
        return Colors.blue;
      case EmojiValues.love:
        return Colors.red;
      case EmojiValues.happy || EmojiValues.sad || EmojiValues.wow:
        return Colors.orange;
      case EmojiValues.angry:
        return Colors.deepOrange;
    }
  }

  initEmojiValue() {
    if (widget.initialEmojiValue == EmojiValues.like.name) {
      emojiValue = EmojiValues.like;
    } else if (widget.initialEmojiValue == EmojiValues.love.name) {
      emojiValue = EmojiValues.love;
      emoji = SvgPicture.asset(AssetsIcons.love);
    } else if (widget.initialEmojiValue == EmojiValues.happy.name) {
      emojiValue = EmojiValues.happy;
      emoji = SvgPicture.asset(AssetsIcons.happy);
    } else if (widget.initialEmojiValue == EmojiValues.wow.name) {
      emojiValue = EmojiValues.wow;
      emoji = SvgPicture.asset(AssetsIcons.wow);
    } else if (widget.initialEmojiValue == EmojiValues.sad.name) {
      emojiValue = EmojiValues.sad;
      emoji = SvgPicture.asset(AssetsIcons.sad);
    } else if (widget.initialEmojiValue == EmojiValues.angry.name) {
      emojiValue = EmojiValues.angry;
      emoji = SvgPicture.asset(AssetsIcons.angry);
    } else {
      emojiValue = EmojiValues.initial;
    }
  }

  reactOrUnReact() async {
    if (widget.reactedType == ReactedType.post) {
      getPostsCubit(context).reactToPost(postId: widget.reactedId, reaction: emojiValue.name);
    } else if (widget.reactedType == ReactedType.comment) {
      getCommentsReactionsCubit(context).reactComment(
        reaction: emojiValue.name,
        postId: widget.postCommentId!,
        commentId: widget.reactedId,
      );
    }
  }

  @override
  void initState() {
    initEmojiValue();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    return Align(
      alignment: Alignment.center,
      child: ReactionButton<EmojiValues>(
        boxPadding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        itemSize: widget.isMessageReact ? const Size(30, 30) : const Size(53, 55),
        boxColor: Colors.white.withOpacity(.85),
        onReactionChanged: (Reaction<EmojiValues>? reaction) {
          isLiked = !isLiked;
          if (reaction == null) {
            emojiValue = EmojiValues.initial;
            isLiked = false;
            emoji = SvgPicture.asset(AssetsIcons.like);
            if(widget.text != null){
              widget.text = "${int.parse(widget.text!) - 1}";
            }
          } else {
            emojiValue = reaction.value!;
            emoji = reaction.icon;
            if(widget.text != null){
                widget.text = "${int.parse(widget.text!) + 1}";
            }
          }
          setState(() {});
          reactOrUnReact();
          },
        reactions: <Reaction<EmojiValues>>[
          Reaction<EmojiValues>(
            value: EmojiValues.like,
            icon: SvgPicture.asset(
              AssetsIcons.likeEmoji,
            ),
          ),
          Reaction<EmojiValues>(
            value: EmojiValues.love,
            icon: SvgPicture.asset(AssetsIcons.love),
          ),
          Reaction<EmojiValues>(
            value: EmojiValues.happy,
            icon: SvgPicture.asset(AssetsIcons.happy),
          ),
          Reaction<EmojiValues>(
            value: EmojiValues.wow,
            icon: SvgPicture.asset(AssetsIcons.wow),
          ),
          Reaction<EmojiValues>(
            value: EmojiValues.sad,
            icon: SvgPicture.asset(AssetsIcons.sad),
          ),
          Reaction<EmojiValues>(
            value: EmojiValues.angry,
            icon: SvgPicture.asset(AssetsIcons.angry),
          ),
        ],
        child: Row(
          children: [
            if (widget.showEmoji)
              SizedBox(
                width: 20,
                height: 20,
                child: emoji,
              ),
            if (widget.showText)
              const SizedBox(
                width: 5,
              ),

            if (widget.showText)
              Text(
                widget.text ?? (emojiValue == EmojiValues.initial ? locale.like : emojiValue.name),
                style: widget.textStyle == null
                    ? Theme.of(context).textTheme.bodyMedium!.copyWith(color: getLikeButtonColored())
                    : widget.textStyle!.copyWith(
                        color: getLikeButtonColored(),
                      ),
              )
          ],
        ),
      ),
    );
  }
}
