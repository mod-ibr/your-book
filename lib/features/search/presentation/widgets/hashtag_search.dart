import 'package:flutter/material.dart';
import 'package:yourbook/core/utils/app_router.dart';

class HashtagSearchBuilder extends StatelessWidget {
  const HashtagSearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    List<String> tags = [
      'Egypt Cup',
      'Zamalek',
      'Flutter',
      'Books',
    ];

    return ListView.builder(
      itemCount: tags.length,
      itemBuilder: (context, index) {
        return InkWell(
            onTap: () {
              Navigator.pushNamed(context, kTrendNowDetailsView,
                  arguments: tags[index]);
            },
            child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: theme.colorScheme.secondary,
                  child: Text(
                    '${index + 1}',
                    style: theme.textTheme.titleLarge
                        ?.copyWith(color: theme.colorScheme.background),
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
                              style: theme.textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSurface),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )));
      },
    );
  }
}
