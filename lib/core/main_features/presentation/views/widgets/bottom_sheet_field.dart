import 'package:flutter/material.dart';

class BottomSheetField extends StatelessWidget {
  final String? title;
  final String hint, data;
  final Function onTap;
  const BottomSheetField(
      {super.key,
      this.title,
      required this.hint,
      required this.onTap,
      required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              title!,
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        InkWell(
          onTap: () => onTap(),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
                border: Border.all(color: theme.colorScheme.surface),
                borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    data.isNotEmpty ? data : hint,
                    style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: data.isNotEmpty
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onTertiary.withOpacity(0.6)),
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down_outlined,
                  color: theme.colorScheme.secondary,
                  size: size.width * 0.1,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
