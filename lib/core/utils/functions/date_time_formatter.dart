import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';

///This function takes DateTime and format it
/// * [context] context of widget
/// * [dateTime] to be formatted
/// * Formats:
/// * "MMM d, h:mm a" => 16 Jan, 6:00PM
/// * "yMMMd" => 16 Jan 2022
/// * "jm" => 6:00PM
String dateTimeFormatter(BuildContext context, DateTime dateTime,
    {String format = "yMMMd"}) {
  final preferencesCubit = getPreferencesCubit(context);
  var formatter = DateFormat(format, preferencesCubit.locale.languageCode);
  return formatter.format(dateTime);
}

// calculate the difference between current time and added time
String getDifferenceInTime (String createdAt,BuildContext context){
  final locale = getL10n(context);
  DateTime loadedTime = DateTime.parse(createdAt);
  Duration duration =  DateTime.now().difference(loadedTime);
  if(duration.inDays >= 365){
    return "${duration.inDays % 365} ${locale.year}";
  }else if (duration.inDays >= 30){
    return "${duration.inDays % 30} ${locale.month}";
  } else if (duration.inDays > 0){
    return "${duration.inDays} ${locale.day}";
  } else if (duration.inHours > 0){
    return "${duration.inHours} ${locale.hour}";
  }else if (duration.inMinutes > 0){
    return "${duration.inMinutes} ${locale.minute}";
  }
  return locale.just_now;
}