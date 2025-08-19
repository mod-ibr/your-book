import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';

class SelectLanguageCard extends StatelessWidget {
  final String title, flag;
  final bool isSelected;
  final Function onTap;
  const SelectLanguageCard({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.flag,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        color: theme.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: theme.colorScheme.primary,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
        elevation: 5.0,
        child: ListTile(
          minVerticalPadding: 8,
          title: Text(title),
          leading: Image.asset(
            flag,
            fit: BoxFit.fitHeight,
            width: size.width * 0.1,
          ),
          trailing: isSelected
              ? SvgPicture.asset(
                  AssetsIcons.success,
                  fit: BoxFit.fitHeight,
                  width: size.width * 0.06,
                )
              : null,
          onTap: () {
            onTap();
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
