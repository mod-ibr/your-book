import 'package:flutter/material.dart';

import '../../../manager/profile_cubit/profile_cubit.dart';

class InterestItemProfile extends StatefulWidget {
  final int index;
  final String label;
  const InterestItemProfile(
      {super.key, required this.label, required this.index});

  @override
  State<InterestItemProfile> createState() => _InterestItemProfileState();
}

class _InterestItemProfileState extends State<InterestItemProfile> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => interestItemHandler(widget.index),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.secondary
                : theme.colorScheme.surface.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 0.5)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(isSelected ? Icons.check : Icons.add),
            Text(widget.label),
          ],
        ),
      ),
    );
  }

  void interestItemHandler(int interestIdex) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    setState(
      () {
        isSelected = !isSelected;
        profileCubit.addRemoveInterest(interestIdex);
        debugPrint('The ${widget.label} is Selected : $isSelected');
      },
    );
  }
}
