import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';

class StateWidget extends StatelessWidget {
  final String title, btnLabel;
  final String? stateIcon;
  final Function onTaP;
  const StateWidget({
    super.key,
    required this.title,
    required this.btnLabel,
    required this.onTaP,
    this.stateIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (stateIcon != null) SvgPicture.asset(stateIcon!),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.onTertiary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ElevatedBtn(
          title: btnLabel,
          width: size.width * 0.4,
          onTap: onTaP,
        )
      ],
    );
  }
}
