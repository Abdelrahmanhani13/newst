import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_colors.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: AppColors.primaryColor,
  scaffoldBackgroundColor: AppColors.scaffoldBackGroundColor,

  // colorScheme: ColorScheme.light(
  //   primary: const Color(0xFF006C4F), // slightly darker green than accent
  //   primaryContainer: const Color(0xFFE8F5F0), // light green tint
  //   onPrimaryContainer: const Color(0xFF003822),
  // ),
  // scaffoldBackgroundColor: const Color(0xFFFAFAFA),
  // appBarTheme: const AppBarTheme(
  //   backgroundColor: Color(0xFFFAFAFA),
  //   elevation: 0, // modern flat look (optional: 1 or 2 if you prefer shadow)
  //   titleTextStyle: TextStyle(
  //     color: Colors.black87,
  //     fontSize: 20,
  //     fontWeight: FontWeight.w500,
  //   ),
  //   centerTitle: true,
  //   iconTheme: IconThemeData(color: Colors.black87),
  // ),

  // textTheme: const TextTheme(
  //   displaySmall: TextStyle(
  //     fontSize: 24,
  //     fontWeight: FontWeight.w400,
  //     color: Color(0xFF1A1A1A),
  //   ),
  //   displayMedium: TextStyle(
  //     fontSize: 28,
  //     fontWeight: FontWeight.w400,
  //     color: Color(0xFF111111),
  //   ),
  //   displayLarge: TextStyle(
  //     fontSize: 32,
  //     fontWeight: FontWeight.w400,
  //     color: Color(0xFF0F0F0F),
  //   ),
  //   labelSmall: TextStyle(
  //     fontSize: 16,
  //     color: Color(0xFF1A1A1A),
  //     fontWeight: FontWeight.w500,
  //   ),
  //   titleSmall: TextStyle(
  //     fontSize: 14,
  //     color: Color(0xFF6B6B6B),
  //     fontWeight: FontWeight.w400,
  //   ),
  //   titleMedium: TextStyle(
  //     color: Color(0xFF8A8A8A),
  //     fontSize: 16,
  //     fontWeight: FontWeight.w400,
  //     decoration: TextDecoration.lineThrough,
  //   ),
  // ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.primaryColor),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStateProperty.all(Colors.white),
      backgroundColor: WidgetStateProperty.all(AppColors.primaryColor),
      shape: WidgetStateProperty.all(
        const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
    ),
  ),

  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: Colors.white, // very light gray-blue
    hintStyle: TextStyle(color: Colors.black),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: Color(0xFF006C4F), width: 1.5),
    ),
  ),

  // checkboxTheme: CheckboxThemeData(
  //   fillColor: WidgetStateProperty.resolveWith((states) {
  //     if (states.contains(WidgetState.selected)) {
  //       return const Color(0xff15B86C);
  //     }
  //     return Colors.transparent;
  //   }),
  //   checkColor: WidgetStateProperty.all(Colors.white),
  //   side: const BorderSide(color: Color(0xffB0B0B0), width: 1.5),
  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
  // ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: AppColors.backgroundColor,
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: Color(0xff363636),
    selectedItemColor: AppColors.primaryColor,
  ),
  splashFactory: NoSplash.splashFactory,

  // popupMenuTheme: PopupMenuThemeData(
  //   color: Color(0xFFE8F5F0),
  //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //   labelTextStyle: WidgetStateProperty.all(
  //     TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),
  //   ),
  // ),
);
