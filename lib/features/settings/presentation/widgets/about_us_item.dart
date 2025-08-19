import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AboutUsItem extends StatelessWidget {
  const AboutUsItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final locale = getL10n(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                    color: theme.colorScheme.secondary,
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(
                  Icons.question_mark_rounded,
                  color: theme.colorScheme.background,
                ),
              ),
              const Gap(20),
              Text(
                'Who are we',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const Gap(10),
          Text(
            'Its My Bio Its My BioIts My BioIts My BioIts My BioIts My BioIts My BioIts My BioIts My Bio.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
