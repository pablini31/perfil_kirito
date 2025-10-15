import 'package:flutter/material.dart';

class AppTheme {
  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color accentColor = Colors.indigo;
  static const Color textColor = Colors.black87;
  static const Color lightTextColor = Colors.grey;
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardBackgroundColor = Colors.white;
  static const Color iconColor = Colors.black54;

  // Text Styles
  static const TextStyle headline1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textColor,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: textColor,
  );

  static const TextStyle subtitle1 = TextStyle(
    fontSize: 16,
    color: lightTextColor,
  );

  static const TextStyle bodyText1 = TextStyle(
    fontSize: 16,
    color: textColor,
  );

  static const TextStyle bodyText2 = TextStyle(
    fontSize: 14,
    color: lightTextColor,
  );

  // Spacing
  static const SizedBox verticalSpacingS = SizedBox(height: 8);
  static const SizedBox verticalSpacingM = SizedBox(height: 16);
  static const SizedBox verticalSpacingL = SizedBox(height: 24);

  // Themes
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: iconColor),
        titleTextStyle: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 8.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: AppStyles.headline1,
        headlineMedium: AppStyles.headline2,
        titleMedium: AppStyles.subtitle1,
        bodyLarge: AppStyles.bodyText1,
        bodyMedium: AppStyles.bodyText2,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: accentColor,
      ),
      // Adjust colors for dark theme
      scaffoldBackgroundColor: Colors.grey[900],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white70),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 8.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        color: Colors.grey[850],
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: AppStyles.headline1.copyWith(color: Colors.white),
        headlineMedium: AppStyles.headline2.copyWith(color: Colors.white),
        titleMedium: AppStyles.subtitle1.copyWith(color: Colors.white70),
        bodyLarge: AppStyles.bodyText1.copyWith(color: Colors.white),
        bodyMedium: AppStyles.bodyText2.copyWith(color: Colors.white70),
      ),
    );
  }
}

// AppStyles for direct use if theme is not used for everything
class AppStyles {
    static const TextStyle headline1 = AppTheme.headline1;
    static const TextStyle headline2 = AppTheme.headline2;
    static const TextStyle subtitle1 = AppTheme.subtitle1;
    static const TextStyle bodyText1 = AppTheme.bodyText1;
    static const TextStyle bodyText2 = AppTheme.bodyText2;
}

class AppSpacing {
    static const SizedBox verticalSpacingS = AppTheme.verticalSpacingS;
    static const SizedBox verticalSpacingM = AppTheme.verticalSpacingM;
    static const SizedBox verticalSpacingL = AppTheme.verticalSpacingL;
}
