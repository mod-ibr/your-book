import 'package:flutter/material.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/theme/color_scheme.dart';
import 'package:yourbook/core/theme/colors/colors_palette.dart';

final kLightThemeData = ThemeData(
    useMaterial3: false,
    fontFamily: kCairoMainFont,
    brightness: Brightness.light,
    colorScheme: kLightColorScheme,
    scaffoldBackgroundColor: LightPalette.blueDark,
    scrollbarTheme: ScrollbarThemeData(
      trackColor:
          MaterialStatePropertyAll(kLightColorScheme.secondary.withOpacity(.2)),
      radius: const Radius.circular(20),
      trackVisibility: const MaterialStatePropertyAll(true),
      thumbVisibility: const MaterialStatePropertyAll(true),
      thickness: const MaterialStatePropertyAll(10),
      thumbColor: MaterialStatePropertyAll(kLightColorScheme.secondary),
    ));
