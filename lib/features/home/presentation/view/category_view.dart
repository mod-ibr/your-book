import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/home/data/dummy-data/category.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.category,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: theme.colorScheme.onTertiary.withOpacity(.05),
              ),
              child: TextField(
                onChanged: (val) {},
                decoration: InputDecoration(
                    hintText: locale.search,
                    hintStyle: theme.textTheme.bodyLarge,
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(AssetsIcons.searchField),
                    )),
              ),
            ),
            Expanded(
              child: GridView.builder(
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2),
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
                                      height: 1,
                                      color: theme.colorScheme.background),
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
              ),
            )
          ],
        ),
      ),
    );
  }
}
