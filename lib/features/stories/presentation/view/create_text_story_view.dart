import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/bottom_sheet.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/stories/data/models/create_story_request.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_states.dart';
import 'package:yourbook/features/stories/presentation/widgets/story_privacy.dart';

class CreateTextStoryView extends StatefulWidget {
  const CreateTextStoryView({super.key});

  @override
  State<CreateTextStoryView> createState() => _CreateTextStoryViewState();
}

class _CreateTextStoryViewState extends State<CreateTextStoryView> {
  bool showColors = false;
  Color? selectedColor = const Color(0xffffffff);
  late StoriesCubit storiesCubit;
  var textCon = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return BlocListener<StoriesCubit, StoriesStates>(
      listener: (context, state) {
        if (state is StoryIsCreatedSuccessfullyState) {
          Navigator.pushReplacementNamed(context, kMainView);
        }
      },
      child: Scaffold(
        appBar: AppBarCustom(
          title: locale.addStory,
          centerTitle: true,
          automaticallyImplyLeading: true,
        ),
        body: ViewBody(
          applyPadding: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      color: selectedColor,
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30))),
                  child: Stack(
                    children: [
                      Center(
                        child: TextField(
                          style: theme.textTheme.headlineSmall,
                          autofocus: true,
                          expands: true,
                          maxLines: null,
                          minLines: null,
                          controller: textCon,
                          textAlignVertical: TextAlignVertical.center,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 20),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  showColors = !showColors;
                                });
                              },
                              icon: Icon(
                                Icons.palette,
                                size: 45,
                                color: theme.colorScheme.secondary,
                              ),
                              splashColor: theme.colorScheme.primary,
                            ),
                            const Spacer(),
                            ElevatedBtn(
                                width: 100,
                                title: locale.done,
                                onTap: showStoryPrivacy)
                          ],
                        ),
                      ),
                      showColors
                          ? Positioned(
                              bottom: 15,
                              right: 10,
                              left: 10,
                              child: SizedBox(
                                height: 56,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 10,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            selectedColor =
                                                textPostColors[index];
                                          });
                                        },
                                        child: CircleAvatar(
                                          radius: 28,
                                          backgroundColor: index == 0
                                              ? textPostColors[0]
                                              : selectedColor ==
                                                      textPostColors[index]
                                                  ? theme.colorScheme.secondary
                                                  : textPostColors[0],
                                          child: index == 0
                                              ? Icon(
                                                  size: 55,
                                                  color: theme
                                                      .colorScheme.onSurface
                                                      .withOpacity(.6),
                                                  Icons.not_interested_rounded)
                                              : CircleAvatar(
                                                  radius: 25,
                                                  backgroundColor:
                                                      textPostColors[index],
                                                ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            )
                          : const SizedBox(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showStoryPrivacy() {
    showBottomSheetCustom(
      context: context,
      child: StoryPrivacy(
        onDone: (privacy) {
          Navigator.pop(context);
          postNow(privacy: privacy);
        },
      ),
    );
  }

  Future<void> postNow({
    required PrivacyGroupValue privacy,
  }) async {
    storiesCubit.createStory(
      createStoryRequestModel: CreateStoryRequestModel(
        content: textCon.text,
        privacy: privacy.name,
        contentBackground:
            '#${selectedColor?.value.toRadixString(16).padLeft(8, '0')}',
      ),
    );
  }
}
