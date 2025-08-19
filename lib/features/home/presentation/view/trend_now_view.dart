import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/home/presentation/widgets/custom_search_field.dart';

class TrendingNowView extends StatelessWidget {
  TrendingNowView({super.key});

  final List<String> tags = [
    'Egypt Cup',
    'Zamalek',
    'Flutter',
    'Books',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: const AppBarCustom(
        title: 'Trends Now',
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const CustomSearchField(),
            Expanded(
              child: ListView.builder(
                itemCount: tags.length,
                itemBuilder: (context, index) {
                  return InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, kTrendNowDetailsView,
                            arguments: tags[index]);
                      },
                      child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          leading: CircleAvatar(
                            radius: 25,
                            backgroundColor: theme.colorScheme.secondary,
                            child: Text(
                              '${index + 1}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                  color: theme.colorScheme.background),
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        tags[index],
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.titleMedium!
                                            .copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: theme
                                                    .colorScheme.onSurface),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )));
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
