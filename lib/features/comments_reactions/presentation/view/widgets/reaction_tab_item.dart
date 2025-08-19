
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReactionTabItem extends StatelessWidget {
  const ReactionTabItem({Key? key,required this.icon,required this.number,required this.color}) : super(key: key);
  final String icon ;
  final String number ;
  final Color color ;

  @override
  Widget build(BuildContext context) {
    return  Tab(
      child: SizedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              icon,
              width: 20,
              height: 20,
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              number,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}