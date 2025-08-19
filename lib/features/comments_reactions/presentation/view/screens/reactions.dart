import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/reaction_body.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/widgets/reaction_tab_item.dart';
import 'package:yourbook/features/posts/data/model/get_my_posts_response/reaction_data.dart';
import 'package:yourbook/features/posts/data/model/get_post_reaction/user_reaction_model.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';


class ReactionsScreen extends StatefulWidget {
  const ReactionsScreen({Key? key, required this.reactedId, required this.reactions}) : super(key: key);
  final String reactedId;
  final List<ReactionData> reactions;

  @override
  State<ReactionsScreen> createState() => _ReactionsScreenState();
}

class _ReactionsScreenState extends State<ReactionsScreen> with SingleTickerProviderStateMixin{
  int allReactionsLength = 0 ;
  List<String> reactionKeys = [];
  String ? selectedReactionType ;
  late final TabController tabController ;
  List<UserReaction> allReactions = [];

  Color getTabColor({String? selectedReactionTypeInstead}) {
    String ? hold = selectedReactionTypeInstead?? selectedReactionType;
    if(hold == EmojiValues.like.name ){
      return Theme.of(context).colorScheme.primary;
    }else if (hold == EmojiValues.love.name){
      return Colors.red;
    }else if (hold == EmojiValues.wow.name || hold == EmojiValues.happy.name || hold == EmojiValues.sad.name){
      return Colors.orange;
    }else if (hold == EmojiValues.angry.name){
      return Colors.deepOrange;
    }else {
      return Theme.of(context).colorScheme.primary;
    }
  }

  getAllReactionsLength (){
    for (var element in widget.reactions) {
      allReactionsLength += (element.count??0);
    }
    setState(() {});
  }

  String getSVGIconFromReaction(String reactionType){
    if(reactionType == EmojiValues.like.name){
      return AssetsIcons.like;
    }else if (reactionType == EmojiValues.love.name){
      return AssetsIcons.love;
    }else if (reactionType == EmojiValues.sad.name){
      return AssetsIcons.sad;
    }else if (reactionType == EmojiValues.wow.name){
      return AssetsIcons.wow;
    }else if (reactionType == EmojiValues.happy.name){
      return AssetsIcons.happy;
    }else {
      return AssetsIcons.angry;
    }
  }

  getReactionsKeys (){
    for (var element in widget.reactions) {
      reactionKeys.add(element.name!);
    }
    reactionKeys.add("all");
  }

  getReactions(){
    getPostsCubit(context).getPostReactions(postId: widget.reactedId);
  }
  @override
  void initState() {
    getAllReactionsLength();
    getReactionsKeys();
    getReactions();
    tabController = TabController(length: reactionKeys.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBarCustom(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.transparent,
        title: locale.people_who_react,
        titleColor: theme.colorScheme.onSurface,
        centerTitle: true,
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              color: theme.colorScheme.onTertiary.withOpacity(.2),
              thickness: 1,
              height: 1,
            ),
            TabBar(
              isScrollable: true,
              controller: tabController,
              tabAlignment: TabAlignment.start,
              indicatorColor: getTabColor(),
              labelPadding: const EdgeInsets.symmetric(horizontal: 10),
              onTap: (index) {
                selectedReactionType = reactionKeys[index == 0 ? reactionKeys.length - 1 : index - 1];
                setState(() {});
              },
              tabs: List.generate(
                reactionKeys.length,
                    (index) => index == 0
                    ? Tab(
                  child: SizedBox(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          locale.all,
                          style: theme.textTheme.bodyMedium!.copyWith(color: theme.colorScheme.primary),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          "$allReactionsLength",
                          style: theme.textTheme.bodyMedium!.copyWith(color: theme.colorScheme.primary),
                        ),
                      ],
                    ),
                  ),
                )
                    : ReactionTabItem(
                  icon: getSVGIconFromReaction(reactionKeys[index - 1]),
                  number: widget.reactions[index - 1].count.toString(),
                  color: getTabColor(selectedReactionTypeInstead: reactionKeys[index - 1]),
                ),
              ),
            ),
            Divider(
              color: theme.colorScheme.onTertiary.withOpacity(.2),
              thickness: 1,
              height: 1,
            ),
            const SizedBox(height: 20),
            BlocBuilder<PostsCubit,PostState>(
              builder: (context,state){
                if(state is PostReactionsLoadedSuccessfullyState){
                  if(allReactions.isEmpty){
                    for (var element in state.getPostReactionModel.data!) {
                      allReactions.addAll(element.userReactions);
                    }
                  }
                  return SizedBox(
                    height: MediaQuery.of(context).size.height * .6,
                    child: TabBarView(
                      controller: tabController,
                      children: List.generate(reactionKeys.length, (index) {
                        if(reactionKeys[index]=='all'){
                          return ReactionBodyWidget(
                            reactions: allReactions,
                          );
                        }
                        return ReactionBodyWidget(
                          reactions: state.getPostReactionModel.data![index].userReactions,
                        );
                      })
                    ),
                  );
                }
                return Container();
              },
            ),
          ],
        ),
      ),
    );
  }
}