import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_cubit.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_state.dart';
import 'package:yourbook/features/chat/presentation/view/single_group_chats.dart';

class ChatView extends StatefulWidget {
  const ChatView({Key? key}) : super(key: key);

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  getIsGroup() {
    context.read<UIHandlerCubit>().getIsGroup();
  }

  @override
  void initState() {
    getIsGroup();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = getL10n(context);
    return BlocBuilder<UIHandlerCubit, UIHandlerState>(
        buildWhen: (oldState, newState) =>
            newState is LoadedSingleGroupChatState,
        builder: (context, state) {
          if (state is LoadedSingleGroupChatState) {
            return Scaffold(
              appBar: AppBarCustom(
                title: locale.chats,
                centerTitle: true,
                automaticallyImplyLeading: false,
                actions: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: InkWell(
                      onTap: () {},
                      child: SvgPicture.asset(
                        context.watch<UIHandlerCubit>().isGroup!
                            ? AssetsIcons.addGroup
                            : AssetsIcons.addFriend,
                      ),
                    ),
                  ),
                ],
              ),
              body: const ViewBody(
                applyPadding: false,
                child: SingleAndGroupChatsView(),
              ),
            );
          }
          return Container();
        });
  }
}
