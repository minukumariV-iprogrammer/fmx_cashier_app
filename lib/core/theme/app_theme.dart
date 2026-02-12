import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // --- Color Palette ---
  static const Color primaryColor = Color(0xFF0040B8); // A rich, trustworthy Teal
  static const Color primaryLightColor = Color(0xFF0040B8);
  static const Color primaryDarkColor = Color(0xFF001A4A);

  static const Color secondaryColor = Color(0xFFFFA000); // A vibrant Amber/Orange for accents
  static const Color secondaryLightColor = Color(0xFFFFCA28);
  static const Color secondaryDarkColor = Color(0xFFFF8F00);

  static const Color backgroundColor = Color(0xFFF5F5F5); // Light grey for background
  static const Color surfaceColor = Color(0xFFFFFFFF); // White for cards and surfaces
  static const Color scaffoldBackgroundColor = Color(0xFFFFFFFF); // Or slightly different if needed

  static const Color errorColor = Color(0xFFD32F2F); // Standard error red
  static const Color onSuccessColor = Color(0xFF388E3C); // Success green
  static Color shimmerColor= const Color(0xFFD1D1D6);

  // Text Colors
  static const Color textPrimaryColor = Color(0xFF000D25); // Dark grey for primary text
  static const Color textSecondaryColor = Color(0xFF000D25); // Medium grey for secondary text
  static const Color textOnPrimaryColor = Color(0xFFFFFFFF); // Text on primary background
  static const Color textOnSecondaryColor = Color(0xFF212121); // Text on secondary background
  static const Color textHintColor = Color(0xFFBDBDBD);
  static const Color grey = Color(0xFFE1E1E1);
  static const Color wheelBorderOne = Color(0xFF0040B8);
  static const Color wheelBorderTwo = Color(0xFFEB1260);
  static const Color questionColorOne = Color(0xFFFFD9D6);
  static const Color questionColorTwo = Color(0xFFFFCAC6);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color greyText = Color(0xFF808080);
  static const Color lightGrey = Color(0xFFE6EBF6);
  static const Color textBlack = Color(0xFF010713);
  static const Color textColor = Color(0xFF666666);
  static const Color blueShade = Color(0xFF1A4EAF);
  static const Color color407BFF = Color(0xFF407BFF);
  static const Color color333333 = Color(0xFF333333);
  static const Color color4D4D4D = Color(0xFF4D4D4D);
  static const Color color1A1A1A = Color(0xFF1A1A1A);
  static const Color color525A63 = Color(0xFF525A63);
  static const Color color999999 = Color(0xFF999999);
  static const Color colorD3E1F4 = Color(0xFFD3E1F4);
  static const Color color233038 = Color(0xFF233038);
  static const Color color6AC259= Color(0xFF6AC259);
  static const Color color3ABE19 = Color(0xFF3ABE19);
  static const Color color8C8BB7= Color(0xFF8C8BB7);
  static const Color color888888= Color(0xFF888888);
  static const Color color8C8B87= Color(0xFF8C8B87);
  static const Color colorE5E5E5= Color(0xFFE5E5E5);
  static const Color color001246= Color(0xFF001246);
  static const Color colorFCE700= Color(0xFFFCE700);
  static const Color colorEEEEEE= Color(0xFFEEEEEE);
  static const Color colorFF30B0C7= Color(0xFF30B0C7);
  static const Color colorFFE6EBF6= Color(0xFFE6EBF6);
  static const Color colorEA3C69= Color(0xFFEA3C69);
  static const Color colorB2B2B2= Color(0xFFB2B2B2);
  static const Color colorEBFF00= Color(0xFFEBFF00);
  static const Color colorFF3FA6= Color(0xFFFF3FA6);
  static const Color color69FF48= Color(0xFF69FF48);
  static const Color colorCBCED1= Color(0xFFCBCED1);
  static const Color color4B4958= Color(0xFF4B4958);
  static const Color colorEBEDF0= Color(0xFFEBEDF0);
  static const Color colorF2F2F2= Color(0xFFF2F2F2);
  static const Color color637381= Color(0xFF637381);
  static const Color colorF4F6F8= Color(0xFFF4F6F8);
  static const Color color1C252E= Color(0xFF1C252E);
  static const Color color00A76F= Color(0xFF00A76F);
  static const Color colorB76E00= Color(0xFFB76E00);
  static const Color color006C9C= Color(0xFF006C9C);
  static const Color colorB71D18= Color(0xFFB71D18);
  static const Color color00B8D9= Color(0xFF00B8D9);
  static const Color color919EAB= Color(0xFF919EAB);
  static const Color colorFFAB00= Color(0xFFFFAB00);
  static const Color color7D7D7D= Color(0xFF7D7D7D);
  static const Color color1E1E1E= Color(0xFF1E1E1E);
  static const Color colorF2EEF1= Color(0xFFF2EEF1);
  static const Color colorFFF4E6= Color(0xFFFFF4E6);
  static const Color color1C1C1B= Color(0xFF1C1C1B);
  static const Color colorD3D3D3= Color(0xFFD3D3D3);
  static const Color color6750A5= Color(0xFF6750A5);
  static const Color color4A4A4A= Color(0xFF4A4A4A);
  static const Color colorFFC143= Color(0xFFFFC143);
  static const Color colorFE8B00= Color(0xFFFE8B00);
  static const Color color4C5C67= Color(0xFF4C5C67);
  static const Color colorE5F7F7= Color(0xFFE5F7F7);
  static const Color color323232= Color(0xFF323232);
  static const Color colorFE8D03= Color(0xFFFE8D03);
  static const Color color636363= Color(0xFF636363);
  static const Color color0F0258= Color(0xFF0F0258);
  static const Color color000D25= Color(0xFF000D25);
  static const Color color5D5B58= Color(0xFF5D5B58);
  static const Color colorFFD071= Color(0xFFFFD071);
  static const Color colorFF971A= Color(0xFFFF971A);
  static const Color color718AFF= Color(0xFF718AFF);
  static const Color colorF7858A= Color(0xFFF7858A);
  static const Color color79C86= Color(0xFF79C86A);
  static const Color color407435= Color(0xFF407435);
  static const Color color626262= Color(0xFF626262);
  static const Color color5FAF50= Color(0xFF5FAF50);
  static const Color colorD4D4D4= Color(0xFFD4D4D4);
  static const Color colorFFDEDE= Color(0xFFFFDEDE);
  static const Color colorFFF6D4= Color(0xFFFFF6D4);
  static const Color colorFFFFE7= Color(0xFFFFFFE7);
  static const Color colorD9D9D9= Color(0xFFD9D9D9);
  static const Color colorE7EEFF= Color(0xFFE7EEFF);
  static const Color color0047CC= Color(0xFF0047CC);
  static const Color color25BB09= Color(0xFF25BB09);
  static const Color color3370FF= Color(0xFF3370FF);
  static const Color colorFEDA33= Color(0xFFFEDA33);
  static const Color colorF95048= Color(0xFFF95048);
  static const Color color66C2E2= Color(0xFF66C2E2);
  static const Color color47D7AC= Color(0xFF47D7AC);
  static const Color colorFFFFF6= Color(0xFFFFFFF6);

  static const Color color1c252E = Color(0xFF1C252E);
  static const Color color00a76f = Color(0xFF00A76F); // draw awaiting
  static const Color colorffd666 = Color(0xFFFFD666); // live
  static const Color color00b8d9 = Color(0xFF00B8D9); // upcoming
  static const Color colorDB0700 = Color(0xFFDB0700);



  static final TextTheme _textTheme = TextTheme(
    // Headlines
    displayLarge: GoogleFonts.poppins(fontSize: 57.sp, fontWeight: FontWeight.w400, letterSpacing: -0.25, color: textPrimaryColor),
    displayMedium: GoogleFonts.poppins(fontSize: 45.sp, fontWeight: FontWeight.w400, color: textPrimaryColor,letterSpacing: 0,),
    displaySmall: GoogleFonts.poppins(fontSize: 36.sp, fontWeight: FontWeight.w400, color: textPrimaryColor,letterSpacing: 0,),

    headlineLarge: GoogleFonts.poppins(fontSize: 32.sp, fontWeight: FontWeight.w500, color: textPrimaryColor,letterSpacing: 0,),
    headlineMedium: GoogleFonts.poppins(fontSize: 28.sp, fontWeight: FontWeight.w500, color: textPrimaryColor,letterSpacing: 0,),
    headlineSmall: GoogleFonts.poppins(fontSize: 24.sp, fontWeight: FontWeight.w500, color: textPrimaryColor,letterSpacing: 0,),

    titleLarge: GoogleFonts.poppins(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textPrimaryColor,letterSpacing: 0,),
    titleMedium: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w500, letterSpacing: 0, color: textPrimaryColor,),
    titleSmall: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w500, letterSpacing: 0, color: textPrimaryColor),

    // Body Text
    bodyLarge: GoogleFonts.poppins(fontSize: 16.sp, fontWeight: FontWeight.w400, letterSpacing: 0, color: textPrimaryColor),
    bodyMedium: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w400, letterSpacing: 0, color: textSecondaryColor),
    bodySmall: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w400, letterSpacing: 0, color: textSecondaryColor),

    // Labels / Buttons
    labelLarge: GoogleFonts.poppins(fontSize: 14.sp, fontWeight: FontWeight.w600, letterSpacing: 0, color: textOnPrimaryColor),
    labelMedium: GoogleFonts.poppins(fontSize: 12.sp, fontWeight: FontWeight.w500, letterSpacing: 0, color: textPrimaryColor),
    labelSmall: GoogleFonts.poppins(fontSize: 10.sp, fontWeight: FontWeight.w400, letterSpacing: 0, color: textSecondaryColor),
  );

  // --- Light Theme Data ---
  static ThemeData get lightTheme => ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryColor,
      primaryColorLight: primaryLightColor,
      primaryColorDark: primaryDarkColor,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      canvasColor: backgroundColor, // Used for dropdown backgrounds, etc.
      cardColor: surfaceColor,
      dividerColor: Colors.grey[300],
      highlightColor: primaryLightColor.withValues(alpha: 0.1),
      splashColor: primaryLightColor.withValues(alpha:0.2),
      disabledColor: Colors.grey[400],

      splashFactory: InkRipple.splashFactory,


      colorScheme: ColorScheme.light(
        primary: primaryColor,
        primaryContainer: primaryLightColor, // Used for tinted backgrounds for primary elements
        onPrimaryContainer: textPrimaryColor,

        secondary: secondaryColor,
        onSecondary: textOnSecondaryColor,
        secondaryContainer: secondaryLightColor, // Used for tinted backgrounds for secondary elements
        onSecondaryContainer: textPrimaryColor,

        tertiary: const Color(0xFFEF5350), // Example: A Coral for tertiary accents/tags
        onTertiary: textOnPrimaryColor,
        tertiaryContainer: const Color(0xFFFFCDD2),
        onTertiaryContainer: textPrimaryColor,

        error: errorColor,
        errorContainer: const Color(0xFFFFCDD2),
        onErrorContainer: textPrimaryColor,
        onSurface: textPrimaryColor,
        surfaceContainerHighest: const Color(0xFFEEEEEE), // Slightly different surface color
        onSurfaceVariant: textSecondaryColor,

        outline: Colors.grey,
        outlineVariant: Colors.grey[300],

        inversePrimary: primaryLightColor, // For elements on dark backgrounds when primary is light
      ),

      textTheme: _textTheme,

      appBarTheme: AppBarTheme(
        color: primaryColor, // Or surfaceColor for a more modern look with elevation
        elevation: 0, // Or 4.0 for shadow
        iconTheme: const IconThemeData(color: textOnPrimaryColor),
        actionsIconTheme: const IconThemeData(color: textOnPrimaryColor),
        titleTextStyle: _textTheme.titleLarge?.copyWith(color: textOnPrimaryColor, fontWeight: FontWeight.w600),
        centerTitle: true,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: textOnPrimaryColor,
          textStyle: _textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 2,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          textStyle: _textTheme.labelLarge?.copyWith(color: primaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor, width: 1.5),
          textStyle: _textTheme.labelLarge?.copyWith(color: primaryColor),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        hintStyle: _textTheme.bodyMedium?.copyWith(color: textHintColor),
        labelStyle: _textTheme.bodyMedium?.copyWith(color: textSecondaryColor),
        floatingLabelStyle: _textTheme.bodyMedium?.copyWith(color: primaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[400]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[400]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: primaryColor, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: errorColor, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: errorColor, width: 2.0),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        errorStyle: _textTheme.bodySmall?.copyWith(color: errorColor),
      ),

      cardTheme: CardThemeData(
        elevation: 2.0,
        color: surfaceColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: secondaryColor,
        foregroundColor: textOnSecondaryColor,
        elevation: 4.0,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: primaryColor.withValues(alpha:0.1),
        disabledColor: Colors.grey.withValues(alpha:0.5),
        selectedColor: primaryColor,
        secondarySelectedColor: secondaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        labelStyle: _textTheme.bodyMedium?.copyWith(color: primaryDarkColor),
        secondaryLabelStyle: _textTheme.bodyMedium?.copyWith(color: textOnSecondaryColor),
        brightness: Brightness.light,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
            side: const BorderSide(color: primaryColor, width: 0.5)
        ),
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondaryColor,
        selectedLabelStyle: _textTheme.labelSmall?.copyWith(color: primaryColor, fontWeight: FontWeight.w500),
        unselectedLabelStyle: _textTheme.labelSmall?.copyWith(color: textSecondaryColor),
        type: BottomNavigationBarType.fixed, // or .shifting
        elevation: 8.0,
      ),

      // Define other component themes as needed (dialogTheme, tabBarTheme, etc.)
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        titleTextStyle: _textTheme.titleLarge,
        contentTextStyle: _textTheme.bodyMedium,
      ),


      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: primaryDarkColor.withValues(alpha:0.9),
          borderRadius: BorderRadius.circular(4),
        ),
        textStyle: _textTheme.bodySmall?.copyWith(color: textOnPrimaryColor),
      ),
    );
}

/// TODO Dark and light theme support