import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';

///This function takes number localize it
/// * [context] context of widget
/// * [number] to be formatted
String numberLocale(BuildContext context, num number) {
  final preferencesCubit = getPreferencesCubit(context);
  final country = preferencesCubit.isLang("ar") ? "EG" : "US";
  return NumberFormat(
    '#.##',
    "${preferencesCubit.locale.languageCode}_$country",
  ).format(number);
}
