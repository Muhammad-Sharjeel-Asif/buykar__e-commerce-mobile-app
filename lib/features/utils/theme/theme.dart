import 'package:buykar/features/utils/constant/colors.dart';
import 'package:buykar/features/utils/theme/widgets_theme/appbar_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/bottom_sheet_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/checkbox_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/chip_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/elevated_button_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/outlined_button_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/text_field_theme.dart';
import 'package:buykar/features/utils/theme/widgets_theme/text_theme.dart';
import 'package:flutter/material.dart';

class BThemes {
  BThemes._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Nunito',
    primaryColor: BColors.primary,
    disabledColor: BColors.disabledColor,
    textTheme: BTextTheme.lightTextTheme,
    chipTheme: BChipTheme.lightChipTheme,
    scaffoldBackgroundColor: BColors.white,
    appBarTheme: BAppBarTheme.lightAppBarTheme,
    checkboxTheme: BCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: BBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: BElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: BOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: BTextFormFieldTheme.lightInputDecorationTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Nunito',
    primaryColor: BColors.primary,
    disabledColor: BColors.disabledColor,
    textTheme: BTextTheme.darkTextTheme,
    chipTheme: BChipTheme.darkChipTheme,
    scaffoldBackgroundColor: BColors.black,
    appBarTheme: BAppBarTheme.darkAppBarTheme,
    checkboxTheme: BCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: BBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: BElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: BOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: BTextFormFieldTheme.darkInputDecorationTheme,
  );
}
