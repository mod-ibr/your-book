import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/settings/presentation/widgets/about_us_item.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    final locale = getL10n(context);
    return Scaffold(
      appBar: AppBarCustom(
        title: locale.about_us,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return const AboutUsItem();
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
