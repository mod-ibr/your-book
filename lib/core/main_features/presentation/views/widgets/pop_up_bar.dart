import 'package:flutter/material.dart';

class PopUpBar extends StatelessWidget {
  const PopUpBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: 83,
        height: 6,
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(4)),
      ),
    );
  }
}
