import 'package:flutter/material.dart';

/// Travel Companion 应用主题与设计令牌
/// 浅绿主色调 + 浅蓝/浅粉搭配，Apple 风格
abstract class AppColors {
  // 主色（柔绿 Sage Green）
  static const Color primary = Color(0xFF3DAD6F);
  static const Color primaryDark = Color(0xFF2E9258);
  static const Color primaryLight = Color(0xFFB8E6CE);
  static const Color primaryBg = Color(0xFFF0FCF2);
  static const Color primaryBorder = Color(0xFF8ED4AA);

  // 点缀色（暖珊瑚粉 — 搭配绿色）
  static const Color accent = Color(0xFFEF7B6C);
  static const Color accentLight = Color(0xFFFDE8E4);
  static const Color accentDark = Color(0xFFD8584A);

  // 文字（纯灰色系，不带色偏）
  static const Color textPrimary = Color(0xFF1D1D1F);
  static const Color textSecondary = Color(0xFF48484A);
  static const Color textTertiary = Color(0xFF8E8E93);
  static const Color textMuted = Color(0xFFAEAEB2);
  static const Color textPlaceholder = Color(0xFFC7C7CC);

  // 背景（极淡绿白）
  static const Color background = Color(0xFFF3F9F4);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF6FBF7);
  static const Color border = Color(0xFFE5EAE6);
  static const Color divider = Color(0xFFF0F4F1);
  static const Color overlay = Color(0x33000000);

  // 渐变色集合
  static const List<Color> gradientPrimary = [
    Color(0xFF56C08D), Color(0xFF3DAD6F),
  ];
  static const List<Color> gradientWarm = [
    Color(0xFFF2B5A8), Color(0xFFEF7B6C),
  ];
  static const List<Color> gradientSunset = [
    Color(0xFFF0A0B0), Color(0xFFF5D06B),
  ];
  static const List<Color> gradientOcean = [
    Color(0xFF6EC5E9), Color(0xFF52D9CB),
  ];

  // 页面背景渐变
  static const List<Color> gradientBackground = [
    Color(0xFFEFF8F0), Color(0xFFF5FAF6), Color(0xFFFAFCFA),
  ];

  // Memory 页渐变（绿色调）
  static const List<Color> gradientMemory = [
    Color(0xFF3DAD6F), Color(0xFF2E9E88), Color(0xFF34A876),
  ];

  // 标签颜色
  static const Color tagBlue = Color(0xFF5BA8D5);
  static const Color tagBlueText = Color(0xFF4890BC);
  static const Color tagBlueBg = Color(0xFFF0F7FD);

  static const Color tagOrange = Color(0xFFE8934F);
  static const Color tagOrangeText = Color(0xFFD07830);
  static const Color tagOrangeBg = Color(0xFFFFF6EE);

  static const Color tagPurple = Color(0xFF9B8DD7);
  static const Color tagPurpleText = Color(0xFF7E6FC0);
  static const Color tagPurpleBg = Color(0xFFF5F3FF);

  static const Color tagIndigo = Color(0xFF6EA0E8);
  static const Color tagIndigoText = Color(0xFF5080D0);
  static const Color tagIndigoBg = Color(0xFFF0F5FF);

  // 状态色
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9F0A);
  static const Color error = Color(0xFFFF3B30);
  static const Color info = Color(0xFF5BA8D5);

  // 公共
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1D1D1F);

  // 兼容旧代码
  static const Color grey50 = Color(0xFFFAFCFA);
  static const Color grey100 = Color(0xFFF0F4F1);
  static const Color grey200 = Color(0xFFE5EAE6);
  static const Color grey300 = Color(0xFFC7C7CC);
  static const Color grey400 = Color(0xFFAEAEB2);
  static const Color grey500 = Color(0xFF8E8E93);
  static const Color grey600 = Color(0xFF636366);
  static const Color grey700 = Color(0xFF48484A);
  static const Color grey800 = Color(0xFF3A3A3C);
  static const Color grey900 = Color(0xFF1D1D1F);
  static const Color card = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFEF7B6C);
}

abstract class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

abstract class AppRadius {
  static const double xs = 4;
  static const double s = 6;
  static const double sm = 8;
  static const double m = 10;
  static const double md = 12;
  static const double l = 14;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double pill = 9999;
}

abstract class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x06000000),
      blurRadius: 16,
      offset: Offset(0, 2),
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 24,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x303DAD6F),
      blurRadius: 20,
      offset: Offset(0, 6),
    ),
  ];

  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x0C000000),
      blurRadius: 32,
      offset: Offset(0, -4),
    ),
  ];

  static const List<BoxShadow> elevated = [
    BoxShadow(
      color: Color(0x10000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> button = [
    BoxShadow(
      color: Color(0x303DAD6F),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
}

abstract class AppTypography {
  static const String fontFamily = 'PingFang SC';

  static const TextStyle display = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.2,
    letterSpacing: -0.5,
  );

  static const TextStyle h1 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.25,
    letterSpacing: -0.3,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static const TextStyle bodySemibold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  static const TextStyle captionSemibold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle tiny = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  // 兼容旧代码
  static const TextStyle headline1 = display;
  static const TextStyle headline2 = h1;
  static const TextStyle headline3 = h2;
  static const TextStyle title = h3;
  static const TextStyle bodyMedium = body;
  static const TextStyle bodySmall = caption;
}

abstract class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
      ),
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.surface,
      dividerColor: AppColors.divider,
      textTheme: const TextTheme(
        displayLarge: AppTypography.display,
        displayMedium: AppTypography.h1,
        displaySmall: AppTypography.h2,
        titleLarge: AppTypography.h3,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.body,
        bodySmall: AppTypography.caption,
        labelSmall: AppTypography.tiny,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xxl,
            vertical: AppSpacing.md,
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          elevation: 0,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
      ),
    );
  }

  static ThemeData get darkTheme {
    return lightTheme;
  }
}
