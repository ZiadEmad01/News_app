import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/Core/ColorsManager/Colors_Manager.dart';

class ThemeManager {
  static ThemeData Light = ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,
  );
  static ThemeData Dark = ThemeData(
    scaffoldBackgroundColor: ColorsManager.black,
    appBarTheme: AppBarTheme(
      backgroundColor: ColorsManager.black,
      foregroundColor: ColorsManager.white,
      centerTitle: true,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 20.sp,
        color: ColorsManager.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.inter(color: ColorsManager.white,fontSize: 24,fontWeight: FontWeight.w500),
    ),
  );
}
