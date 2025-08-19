import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_cubit.dart';
import 'package:yourbook/features/chat/presentation/view/widgets/chat_body.dart';

class SingleAndGroupChatsView extends StatefulWidget {
  const SingleAndGroupChatsView({Key? key}) : super(key: key);

  @override
  State<SingleAndGroupChatsView> createState() => _SingleAndGroupChatsView();
}

class _SingleAndGroupChatsView extends State<SingleAndGroupChatsView>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> users = [
    {
      "name": "Amir",
      "online": true,
      "unReadMessage": 2,
      "isSeen": true,
    },
    {
      "name": "Amir",
      "online": false,
      "unReadMessage": 0,
      "isSeen": true,
    },
    {
      "name": "Amir",
      "online": true,
      "unReadMessage": 0,
      "isSeen": false,
    },
    {
      "name": "Amir",
      "online": false,
      "unReadMessage": 0,
      "isSeen": true,
    },
    {
      "name": "Amir",
      "online": true,
      "unReadMessage": 0,
      "isSeen": false,
    },
  ];
  List<Map<String, dynamic>> filterUsers = [];
  late final TabController _tabController;
  bool isFiltering = false;
  late bool isGroup;

  filter(String query) {
    setState(() {
      filterUsers = users
          .where((item) =>
              item['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    filterUsers = users;
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        if (_tabController.index == 0) {
          context.read<UIHandlerCubit>().setIsGroup(false);
        } else {
          context.read<UIHandlerCubit>().setIsGroup(true);
        }
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    isGroup = context.read<UIHandlerCubit>().isGroup!;
    final locale = getL10n(context);
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          SliverList(
            delegate: SliverChildListDelegate.fixed(
              [
                const SizedBox(
                  height: 30,
                ),
                // tab bar ( chats , groups )
                Container(
                  margin: EdgeInsets.symmetric(horizontal: size.width * .2),
                  child: TabBar(
                    controller: _tabController,
                    labelPadding: const EdgeInsets.only(bottom: 10),
                    tabs: [
                      Text(
                        locale.chats,
                        style: theme.textTheme.titleSmall!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        locale.groups,
                        style: theme.textTheme.titleSmall!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                // text field
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: theme.colorScheme.onTertiary.withOpacity(.05),
                  ),
                  child: TextField(
                    onChanged: (val) {
                      setState(() {
                        isFiltering = val.isEmpty ? false : true;
                      });
                      filter(val);
                    },
                    decoration: InputDecoration(
                        hintText: isGroup
                            ? locale.enter_group_name
                            : locale.enter_user_name,
                        hintStyle: theme.textTheme.bodyLarge,
                        border: InputBorder.none,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(AssetsIcons.search),
                        )
                        // prefixIcon: Icon(Icons.search,color: Colors.black,)
                        ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _tabController,
        children: [
          ChatBodyWidget(
            users: filterUsers,
            isGroup: false,
            isFiltering: isFiltering,
          ),
          ChatBodyWidget(
            users: filterUsers,
            isGroup: true,
            isFiltering: isFiltering,
          ),
        ],
      ),
    );
  }
}
