import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/home/data/dummy-data/category.dart';

class HomeCategoryBuilder extends StatelessWidget {
  const HomeCategoryBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Text(
                locale.category,
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    kCategoryView,
                  );
                },
                child: Row(
                  children: [
                    Text(
                      locale.seeAll,
                      style: theme.textTheme.titleSmall!
                          .copyWith(color: theme.colorScheme.primary),
                    ),
                    const Gap(10),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 12, color: theme.colorScheme.primary),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(context, kCategoryDetailsView,
                      arguments: categories[index].name);
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    alignment: AlignmentDirectional.bottomEnd,
                    children: [
                      Container(
                        width: size.width * .4,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              categories[index].name,
                              style: theme.textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.background),
                            ),
                            Text(
                              categories[index].num,
                              style: theme.textTheme.titleMedium!.copyWith(
                                  height: 1,
                                  color: theme.colorScheme.background),
                            ),
                          ],
                        ),
                      ),
                      Image.asset(
                        'assets/images/dummy/category.png',
                        width: size.width * .2,
                        fit: BoxFit.cover,
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
