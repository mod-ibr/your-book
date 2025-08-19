import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/home/presentation/widgets/custom_search_field.dart';

class HelpCenterView extends StatefulWidget {
  const HelpCenterView({super.key});

  @override
  State<HelpCenterView> createState() => _HelpCenterViewState();
}

class _HelpCenterViewState extends State<HelpCenterView> {
  int isExpansion = -1;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.help_center,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const CustomSearchField(),
              const Gap(10),
              Expanded(
                child: Scrollbar(
                  scrollbarOrientation: ScrollbarOrientation.left,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                  child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      AssetsIcons.notification,
                                      width: 30,
                                      colorFilter: ColorFilter.mode(
                                          theme.colorScheme.background,
                                          BlendMode.srcIn),
                                    ),
                                    const Gap(10),
                                    Text(
                                      'Questions about Getting Started',
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(
                                              color:
                                                  theme.colorScheme.background),
                                    )
                                  ],
                                ),
                              )),
                              const Gap(15),
                              Expanded(
                                  child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                    color: theme.colorScheme.secondary,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      AssetsIcons.warning,
                                      width: 30,
                                      colorFilter: ColorFilter.mode(
                                          theme.colorScheme.background,
                                          BlendMode.srcIn),
                                    ),
                                    const Gap(10),
                                    Text(
                                      'Questions about Privacy',
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(
                                              color:
                                                  theme.colorScheme.background),
                                    )
                                  ],
                                ),
                              )),
                            ],
                          ),
                          const Gap(15),
                          Row(
                            children: [
                              Text(
                                locale.top_questions,
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          const Gap(10),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 6,
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                margin: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: theme.colorScheme.surface),
                                ),
                                child: ExpansionTile(
                                  tilePadding: const EdgeInsets.all(0),
                                  trailing: Icon(isExpansion == index
                                      ? Icons.remove
                                      : Icons.add),
                                  onExpansionChanged: (value) {
                                    if (value) {
                                      setState(() {
                                        isExpansion = index;
                                      });
                                    } else {
                                      setState(() {
                                        isExpansion = -1;
                                      });
                                    }
                                  },
                                  title: Text(
                                    'Quetion Here',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  children: [
                                    Text(
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in.Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo pharetra in sit semper et. Amet quam placerat sem.Ullamcorper suspendisse aenean leo pharetra in sit semper et. Amet quam placerat sem.',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
