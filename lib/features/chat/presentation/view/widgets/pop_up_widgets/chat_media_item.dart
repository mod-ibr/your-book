import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatMediaItem extends StatelessWidget {
  const ChatMediaItem({Key? key, required this.icon}) : super(key: key);
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: Theme.of(context).colorScheme.secondary),
      child: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.background, BlendMode.srcIn),
      ),
    );
  }
}
