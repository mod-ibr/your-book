import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ActionOnChatItem extends StatelessWidget {
  const ActionOnChatItem({Key? key, required this.icon, required this.text})
      : super(key: key);
  final String text;
  final String icon;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: theme.colorScheme.surface.withOpacity(.3),
            width: 1.3,
          )),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            width: 16,
            height: 16,
          ),
          const SizedBox(width: 15),
          Text(
            text,
            style: theme.textTheme.bodyMedium!
                .copyWith(color: theme.colorScheme.onTertiary),
          )
        ],
      ),
    );
  }
}
