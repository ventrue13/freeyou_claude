import 'package:flutter/material.dart';

/// Travel Companion 应用主题与设计令牌
/// 配色升级：深靛蓝 + 珊瑚点缀，高级感配色
abstract class AppColors {
  // 主色（深靛蓝 Indigo）
  static const Color primary = Color(0xFF4F46E5);      // indigo-600
  static const Color primaryDark = Color(0xFF3730A3);  // indigo-800
  static const Color primaryLight = Color(0xFFC7D2FE); // indigo-200
  static const Color primaryBg = Color(0xFFEEF2FF);    // indigo-50
  static const Color primaryBorder = Color(0xFFA5B4FC);// indigo-300

  // 点缀色（珊瑚 Coral — 用于CTA、重点高亮）
  static const Color accent = Color(0xFFFF6B6B);       // coral
  static const Color accentLight = Color(0xFFFFE0E0);
  static const Color accentDark = Color(0xFFE84545);

  // 文字（暖灰色系，更柔和高级）
  static const Color textPrimary = Color(0xFF1E1B4B);   // indigo-950
  static const Color textSecondary = Color(0xFF3F3D56); // 暖灰深
  static const Color textTertiary = Color(0xFF6B7280);  // gray-500
  static const Color textMuted = Color(0xFFA0A3BD);     // 薰衣草灰
  static const Color textPlaceholder = Color(0xFFD1D5DB); // gray-300

  // 背景（微暖白 → 奶油色调）
  static const Color background = Color(0xFFFAFAFC);  // 微蓝白底
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF8F7FF); // 微紫白
  static const Color border = Color(0xFFF0F0F5);      // 淡紫灰
  static const Color divider = Color(0xFFE8E8EE);     // 柔灰
  static const Color overlay = Color(0x66000000);     // black/40

  // 渐变色集合
  static const List<Color> gradientPrimary = [
    Color(0xFF667EEA), Color(0xFF764BA2),
  ];
  static const List<Color> gradientWarm = [
    Color(0xFFF093FB), Color(0xFFF5576C),
  ];
  static const List<Color> gradientSunset = [
    Color(0xFFFA709A), Color(0xFFFEE140),
  ];
  static const List<Color> gradientOcean = [
    Color(0xFF4FACFE), Color(0xFF00F2FE),
  ];
  // 页面背景渐变（从上到下）
  static const List<Color> gradientBackground = [
    Color(0xFFF5F3FF), Color(0xFFFAFAFC), Color(0xFFFFFFFF),
  ];
  // Memory入口页渐变
  static const List<Color> gradientMemory = [
    Color(0xFF667EEA), Color(0xFF764BA2), Color(0xFF6B5CE7),
  ];

  // 标签：交通蓝
  static const Color tagBlue = Color(0xFF3B82F6);
  static const Color tagBlueText = Color(0xFF2563EB);
  static const Color tagBlueBg = Color(0xFFEFF6FF);

  // 标签：美食橙
  static const Color tagOrange = Color(0xFFF97316);
  static const Color tagOrangeText = Color(0xFFEA580C);
  static const Color tagOrangeBg = Color(0xFFFFF7ED);

  // 标签：住宿紫
  static const Color tagPurple = Color(0xFFA855F7);
  static const Color tagPurpleText = Color(0xFF9333EA);
  static const Color tagPurpleBg = Color(0xFFFAF5FF);

  // 标签：景点靛蓝
  static const Color tagIndigo = Color(0xFF6366F1);
  static const Color tagIndigoText = Color(0xFF4338CA);
  static const Color tagIndigoBg = Color(0xFFEEF2FF);

  // 状态色
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // 公共
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1E1B4B);

  // 兼容旧代码
  static const Color grey50 = Color(0xFFFAFAFC);
  static const Color grey100 = Color(0xFFF0F0F5);
  static const Color grey200 = Color(0xFFE8E8EE);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFFA0A3BD);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF6B7280);
  static const Color grey700 = Color(0xFF3F3D56);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF1E1B4B);
  static const Color card = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFFF6B6B);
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
  static const double xs = 6;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 28;
  static const double pill = 9999;
}

abstract class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x05000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> fab = [
    BoxShadow(
      color: Color(0x4D4F46E5),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 32,
      offset: Offset(0, -8),
    ),
  ];

  static const List<BoxShadow> elevated = [
    BoxShadow(
      color: Color(0x18000000),
      blurRadius: 32,
      offset: Offset(0, 12),
    ),
  ];
}

abstract class AppTypography {
  static const String fontFamily = 'PingFang SC';

  static const TextStyle display = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h1 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 16,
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
            fontSize: 14,
            fontWeight: FontWeight.w700,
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
    // 简化版（当前 themeMode = light，未启用）
    return lightTheme;
  }
}
