import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/comments_reactions/data/model/MediaModel.dart';
import 'package:yourbook/features/comments_reactions/data/model/commetn_model.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/add_comment.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/like_button.dart';

class CommentWidget extends StatefulWidget {
  const CommentWidget({Key? key, required this.commentModel,required this.postId,this.parentCommentId}) : super(key: key);
  final CommentModel commentModel;
  final String postId ;
  final String ? parentCommentId;

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  List<MediaModel> images = [];
  MediaModel ? record ;
  bool isReplying = false ;

  separateCommentMedia(){
    for (var element in widget.commentModel.media) {
      if(element.type == CommentMediaTypes.images.name){
        images.add(element);
      }else{
        record = element;
      }
    }
  }

  @override
  void initState() {
    separateCommentMedia();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          // comment data
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // comment image
              SizedBox(
                width: 33,
                height: 33,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: widget.commentModel.commenter.avatar,
                    placeholder: (context, url) => Image.asset(AssetsImages.avatarMale),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              // comment
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onTertiary.withOpacity(.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // commenter name
                      Text(
                        widget.commentModel.commenter.name,
                        style: theme.textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      // comment
                      Text(
                        widget.commentModel.comment,
                      ),
                      if(images.isNotEmpty)
                        SizedBox(
                          height: 120,
                          width: double.infinity,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: images.length,
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              mainAxisExtent: 120,
                            ),
                            itemBuilder: (context,index) => SizedBox(
                              width: 50,
                              height: 120,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(images[index].originalUrl!,
                                fit: BoxFit.cover,
                                ),
                              ),
                            ) ,
                          ),
                        ),
                      if(record != null)
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Container(
                            width: MediaQuery.of(context).size.width * .6,
                            margin: const EdgeInsets.symmetric(vertical: 10,),
                            child: FittedBox(
                              child: VoiceMessageView(
                                innerPadding: 10,
                                circlesColor: theme.colorScheme.secondary,
                                backgroundColor: theme.colorScheme.secondary.withOpacity(.25),
                                activeSliderColor: theme.colorScheme.primary,
                                notActiveSliderColor: theme.colorScheme.secondary.withOpacity(0.25),
                                circlesTextStyle: theme.textTheme.titleMedium!.copyWith(
                                  color: theme.colorScheme.inverseSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                                controller: VoiceController(
                                  audioSrc: record!.originalUrl!,
                                  maxDuration: const Duration(
                                    seconds: 4,
                                  ),
                                  onComplete: () {},
                                  onPause: () {},
                                  onPlaying: () {},
                                  onError: (err) {},
                                  isFile: false,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          // comment actions
          Padding(
            padding: const EdgeInsets.only(left: 80),
            child: Row(
              children: [
                // like button
                LikeButtonReactions(
                  context: context,
                  reactedId: widget.commentModel.id.toString(),
                  reactedType: ReactedType.comment,
                  postCommentId: widget.postId,
                  showText: true,
                  showEmoji: false,
                ),
                const SizedBox(width: 10),
                // reply
                InkWell(
                  onTap: () {
                    setState(() {
                      isReplying = !isReplying ;
                    });
                  },
                  child: Text(
                    locale.reply,
                    style: DefaultTextStyle.of(context).style.copyWith(fontSize: 12, color: theme.colorScheme.onSurface),
                  ),
                ),
              ],
            ),
          ),
          if(isReplying)
            AddCommentWidget(postId: widget.postId,commentId: widget.parentCommentId ?? widget.commentModel.id.toString(),),
        ],
      ),
    );
  }
}
