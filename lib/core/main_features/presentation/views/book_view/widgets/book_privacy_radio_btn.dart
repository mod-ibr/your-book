import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

class BookPrivacyRadioBtn extends StatelessWidget {
  final String title;
  final PrivacyGroupValue bookPrivacyGroupValue;
  const BookPrivacyRadioBtn({
    super.key,
    required this.title,
    required this.bookPrivacyGroupValue,
  });

  @override
  Widget build(BuildContext context) {
    final BookCubit bookCubit = getBookCubit(context);

    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        color: (bookPrivacyGroupValue == bookCubit.bookPrivacyGroupValue)
            ? theme.colorScheme.shadow
            : theme.colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: theme.colorScheme.primary,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
        elevation: 5.0,
        child: RadioListTile(
          title: Text(title),
          value: bookPrivacyGroupValue,
          contentPadding: EdgeInsets.zero,
          groupValue: bookCubit.bookPrivacyGroupValue,
          onChanged: (value) {
            bookCubit.changeBookPrivacy(
                selectedBookPrivacyGroupValue: value!, privacyValue: title);
          },
        ),
      ),
    );
  }
}
