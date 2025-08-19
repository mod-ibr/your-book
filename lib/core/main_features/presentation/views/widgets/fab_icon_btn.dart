import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/main_features/presentation/manager/main_cubit/app_main_cubit.dart';

class FabIconBtn extends StatelessWidget {
  final String title, icon;
  final VoidCallback? onTap;
  const FabIconBtn(
      {super.key, required this.title, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final appMainCubit = getAppMainCubit(context);
    double radius = size.width * 0.2;
    return GestureDetector(
      onTap: appMainCubit.isFabVisible ? onTap : null,
      child: AnimatedOpacity(
        opacity: appMainCubit.isFabVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 350),
        child: Container(
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.all(8),
          child: SizedBox(
            height: radius,
            width: radius,
            child: Card(
              color: theme.colorScheme.secondary,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2 * radius),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      icon,
                      width: size.width * 0.06,
                      colorFilter: ColorFilter.mode(
                        theme.colorScheme.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                    Text(
                      title,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
