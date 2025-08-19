import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';

class PopUpTextField extends StatelessWidget {
  const PopUpTextField({Key? key, this.hintText}) : super(key: key);
  final String? hintText;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);
    return Container(
      height: 42,
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 15),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withOpacity(.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SvgPicture.asset(AssetsIcons.search),
            ),
            border: InputBorder.none,
            hintText: hintText ?? locale.search_keyword,
            hintStyle: theme.textTheme.bodyMedium),
      ),
    );
  }
}
