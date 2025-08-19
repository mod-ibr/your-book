import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/localization/l10n.dart';

class ErrorCustomWidget extends StatelessWidget {
  final String? title;
  final String error;
  final bool isSliverWidget;
  final bool showImage;
  final Color backgroundColor;
  const ErrorCustomWidget({
    Key? key,
    this.title,
    required this.error,
    this.isSliverWidget = false,
    this.showImage = true,
    this.backgroundColor = Colors.transparent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return isSliverWidget
        ? SliverToBoxAdapter(
            child: _buildWidget(context),
          )
        : _buildWidget(context);
  }

  Widget _buildWidget(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return Container(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (showImage) SvgPicture.asset(AssetsIcons.failure),
              const SizedBox(height: 20),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title ?? locale.unknownError,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(color: Colors.red),
                  ),
                  Text(
                    error,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
