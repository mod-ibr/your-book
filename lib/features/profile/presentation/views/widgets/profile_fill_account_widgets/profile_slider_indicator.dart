import 'package:flutter/material.dart';

import '../../../manager/profile_cubit/profile_cubit.dart';

class SliderIndicatorProfile extends StatelessWidget {
  const SliderIndicatorProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final ProfileCubit profileCubit = getProfileCubit(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          profileCubit.getSlides().length,
          (index) => Container(
            height: size.width * 0.006,
            width: size.width * 0.28,
            margin: const EdgeInsets.only(right: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: index <= profileCubit.currentPageIndex
                  ? theme.colorScheme.secondary
                  : theme.colorScheme.surface.withOpacity(0.4),
            ),
          ),
        ),
      ),
    );
  }
}
