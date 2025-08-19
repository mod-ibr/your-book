import 'package:flutter/material.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/home/data/dummy-data/category.dart';

class CategorySearchBuilder extends StatelessWidget {
  const CategorySearchBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return GridView.builder(
      itemCount: 1,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.pushNamed(context, kCategoryDetailsView,
                arguments: categories[index].name);
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: size.width * .5,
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
                            height: 1, color: theme.colorScheme.background),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  'assets/images/dummy/category.png',
                  width: size.width * .27,
                  fit: BoxFit.cover,
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
