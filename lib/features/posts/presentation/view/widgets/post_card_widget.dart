import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:voice_message_package/voice_message_package.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/views/media_view/media_widgets/image_viewer_item.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/cashed_image_url_circle.dart';
import 'package:yourbook/core/utils/functions/date_time_formatter.dart';
import 'package:yourbook/core/utils/functions/post_helper.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/screens/post_comments_reactions.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/like_button.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/media.dart';
import 'package:yourbook/features/posts/data/model/post.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/posts/presentation/view/widgets/post_video_show.dart';

class PostCardWidget extends StatefulWidget {
  const PostCardWidget({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget> {
  List<Media> imagesOrVideos = [];
  List<Media> record = [];

  separatePostMedia() {
    if (widget.post.media != null) {
      for (var element in widget.post.media!) {
        if (element.type == PostMediaType.images.name ||
            element.type == PostMediaType.videos.name) {
          imagesOrVideos.add(element);
        } else {
          record.add(element);
        }
      }
    }
  }

  @override
  void initState() {
    separatePostMedia();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    int colorHex = widget.post.contentBackground == null
        ? 0xffffffff
        : int.parse('0xff${widget.post.contentBackground?.substring(1)}');
    Color color = Color(colorHex);
    return Card(
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: theme.colorScheme.tertiary,
          child: CachedImageUrlCircle(
            imgUrl: widget.post.author!.avatar!,
            enableBorder: false,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.post.author!.name!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium!
                          .copyWith(color: theme.colorScheme.onSurface),
                    ),
                  ),
                  const Gap(5),
                  Text(
                    getDifferenceInTime(widget.post.createdAt!, context),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Gap(5),
            IconButton(
                onPressed: () {}, icon: const Icon(Icons.more_vert_rounded)),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // post content
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              color: color,
              child: Text(
                widget.post.content ?? '',
                style: theme.textTheme.titleMedium!.copyWith(
                  color: theme.colorScheme.onTertiary,
                ),
              ),
            ),
            const Gap(10),
            if (widget.post.taggedFriends != null &&
                widget.post.taggedFriends!.isNotEmpty)
              Container(
                  height: 20,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListView.builder(
                    itemCount: widget.post.taggedFriends!.length,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {},
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          widget.post.taggedFriends![index].name!,
                          style: theme.textTheme.titleSmall!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  )),
            if (imagesOrVideos.isNotEmpty)
              SizedBox(
                height: (imagesOrVideos.length / 2).floor() * 100,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 100,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: imagesOrVideos.length,
                  itemBuilder: (context, index) {
                    if (imagesOrVideos[index].type ==
                        PostMediaType.images.name) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ImageViewerItem(
                                        mediaUrl:
                                            imagesOrVideos[index].originalUrl,
                                      )));
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            imagesOrVideos[index].originalUrl!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    } else if (imagesOrVideos[index].type ==
                        PostMediaType.videos.name) {
                      return PostVideoShow(
                          videoUrl: imagesOrVideos[index].originalUrl!);
                    }
                    return Container();
                  },
                ),
              ),
            if (record.isNotEmpty)
              SizedBox(
                height: (record.length / 2).floor() * 100,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.post.media!.length,
                  itemBuilder: (context, index) {
                    return Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Container(
                        width: MediaQuery.of(context).size.width * .6,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: FittedBox(
                          child: VoiceMessageView(
                            innerPadding: 10,
                            circlesColor: theme.colorScheme.secondary,
                            backgroundColor:
                                theme.colorScheme.secondary.withOpacity(.25),
                            activeSliderColor: theme.colorScheme.primary,
                            notActiveSliderColor:
                                theme.colorScheme.secondary.withOpacity(0.25),
                            circlesTextStyle:
                                theme.textTheme.titleMedium!.copyWith(
                              color: theme.colorScheme.inverseSurface,
                              fontWeight: FontWeight.bold,
                            ),
                            controller: VoiceController(
                              audioSrc: record[index].originalUrl!,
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
                    );
                  },
                ),
              ),
            if (widget.post.media != null && widget.post.media!.isNotEmpty)
              const Gap(10),
            PostFooterActions(
              postModel: widget.post,
            ),
          ],
        ),
      ),
    );
  }
}

class PostFooterActions extends StatefulWidget {
  const PostFooterActions({
    super.key,
    required this.postModel,
  });

  final Post postModel;

  @override
  State<PostFooterActions> createState() => _PostFooterActionsState();
}

class _PostFooterActionsState extends State<PostFooterActions> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Row(
          children: [
            LikeButtonReactions(
                  context: context,
                  reactedId: widget.postModel.id.toString(),
                  reactedType: ReactedType.post,
                  showText: true,
                  text: PostHelper.getReactionCount(
                      widget.postModel.reactionSummary ?? []),
                  textStyle: theme.textTheme.titleMedium!
                      .copyWith(color: theme.colorScheme.onSurface),
                  initialEmojiValue: widget.postModel.myReaction,
            ),
            // Text(
            //   PostHelper.getReactionCount(
            //       widget.postModel.reactionSummary ?? []),
            //   style: theme.textTheme.titleMedium!
            //       .copyWith(color: theme.colorScheme.onSurface),
            // ),
          ],
        ),
        const Gap(40),
        InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              builder: (_) => PostCommentsReactionsScreen(
                postModel: widget.postModel,
              ),
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
            );
          },
          child: Row(
            children: [
              SvgPicture.asset(AssetsIcons.comment),
              Text('12',
                  style: theme.textTheme.titleMedium!
                      .copyWith(color: theme.colorScheme.onSurface)),
            ],
          ),
        ),
        const Gap(40),
        Row(
          children: [
            SvgPicture.asset(AssetsIcons.share),
          ],
        )
      ],
    );
  }
}
