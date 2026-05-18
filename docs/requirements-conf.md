# 旅伴 - 需求配置文档

> 版本: 2.0 | 更新日期: 2026-05-18 | 技术栈: Flutter + Supabase

## 1. 开发环境

| 工具 | 版本 | 说明 |
|------|------|------|
| Flutter SDK | 3.16+ | 框架 |
| Dart SDK | 3.2+ | 语言 |
| Android Studio / VS Code | 最新 | IDE |
| Xcode | 14+（Mac） | iOS 编译 |
| Android SDK | API 23+ | 最低 Android 6.0 |
| iOS Deployment Target | 12.0+ | 最低 iOS 12 |
| Supabase CLI | 2.x | 后端开发 |

## 2. 平台配置

### 2.1 Android

| 项 | 值 |
|----|----|
| minSdkVersion | 23 (Android 6.0) |
| compileSdk | 34 |
| targetSdk | 34 |
| applicationId | `com.ventrue.travel_companion` |
| signing | upload-keystore.jks（待生成） |

### 2.2 iOS

| 项 | 值 |
|----|----|
| Deployment Target | 12.0 |
| Bundle ID | `com.ventrue.travelCompanion` |
| Permissions | NSLocationWhenInUseUsageDescription, NSCameraUsageDescription, NSPhotoLibraryUsageDescription, NSMicrophoneUsageDescription |

### 2.3 必要的运行时权限

| 权限 | Android | iOS | 用途 |
|------|---------|-----|------|
| 网络 | INTERNET | - | 默认 |
| 定位 | ACCESS_FINE_LOCATION | NSLocationWhenInUseUsageDescription | 旅行中实时定位 |
| 相机 | CAMERA | NSCameraUsageDescription | 拍摄照片 |
| 相册 | READ_MEDIA_IMAGES | NSPhotoLibraryUsageDescription | 选择照片 |
| 录音 | RECORD_AUDIO | NSMicrophoneUsageDescription | AI 语音输入（后期） |

---

## 3. 项目依赖（pubspec.yaml）

```yaml
name: travel_companion
description: A travel companion app with AI-powered planning, daily itinerary, and audio guides.
version: 1.0.0+1

environment:
  sdk: '>=3.2.0 <4.0.0'
  flutter: ">=3.16.0"

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  cupertino_icons: ^1.0.6

  # 国际化与日期
  intl: ^0.20.2

  # Supabase
  supabase_flutter: ^2.5.0

  # 状态管理
  flutter_riverpod: ^2.5.1
  hooks_riverpod: ^2.5.1
  flutter_hooks: ^0.20.5

  # 路由
  go_router: ^14.2.0

  # UI / 图片
  cached_network_image: ^3.3.0
  flutter_svg: ^2.0.10
  flutter_animate: ^4.5.0

  # 音频
  audioplayers: ^6.0.0
  just_audio: ^0.9.40         # 备选

  # 地图与定位
  geolocator: ^12.0.0
  flutter_map: ^7.0.2          # OSS方案，避免Google Maps API费用
  latlong2: ^0.9.1

  # 媒体
  image_picker: ^1.1.0
  permission_handler: ^11.3.1

  # HTTP
  http: ^1.1.0
  dio: ^5.4.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  riverpod_generator: ^2.4.0
  build_runner: ^2.4.9

flutter:
  uses-material-design: true

  assets:
    - assets/images/
    - assets/images/scenic/
    - assets/images/trips/
    - assets/icons/

  fonts:
    - family: PingFangSC
      fonts:
        - asset: assets/fonts/PingFangSC-Regular.ttf
        - asset: assets/fonts/PingFangSC-Medium.ttf
          weight: 500
        - asset: assets/fonts/PingFangSC-Semibold.ttf
          weight: 600
```

---

## 4. 设计令牌（Design Tokens）

### 4.1 色彩

```dart
class AppColors {
  // 主色（薄荷绿 emerald 系）
  static const primary       = Color(0xFF10B981); // emerald-500
  static const primaryDark   = Color(0xFF059669); // emerald-600
  static const primaryLight  = Color(0xFFD1FAE5); // emerald-100
  static const primaryBg     = Color(0xFFECFDF5); // emerald-50

  // 文字
  static const textPrimary   = Color(0xFF111827); // gray-900
  static const textSecondary = Color(0xFF6B7280); // gray-500
  static const textTertiary  = Color(0xFF9CA3AF); // gray-400

  // 背景
  static const background    = Color(0xFFF9FAFB); // gray-50
  static const surface       = Color(0xFFFFFFFF);
  static const border        = Color(0xFFF3F4F6); // gray-100
  static const divider       = Color(0xFFE5E7EB); // gray-200

  // 标签（行程活动类型）
  static const tagBlueText   = Color(0xFF2563EB);
  static const tagBlueBg     = Color(0xFFEFF6FF);
  static const tagOrangeText = Color(0xFFEA580C);
  static const tagOrangeBg   = Color(0xFFFFF7ED);
  static const tagPurpleText = Color(0xFF9333EA);
  static const tagPurpleBg   = Color(0xFFFAF5FF);

  // 状态
  static const success       = Color(0xFF10B981);
  static const warning       = Color(0xFFF59E0B);
  static const error         = Color(0xFFEF4444);
  static const info          = Color(0xFF3B82F6);
}
```

### 4.2 间距

```dart
class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double xxl = 24;
  static const double xxxl= 32;
}
```

### 4.3 圆角

```dart
class AppRadius {
  static const double xs   = 6;
  static const double sm   = 12;
  static const double md   = 16;
  static const double lg   = 20;
  static const double xl   = 24;
  static const double pill = 9999;
}
```

### 4.4 阴影

```dart
class AppShadows {
  static const card = [
    BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2)),
  ];
  static const fab = [
    BoxShadow(color: Color(0x4D10B981), blurRadius: 24, offset: Offset(0, 8)),
  ];
}
```

---

## 5. 环境变量

`assets/.env`（不提交到 Git）:

```
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOi...
WEATHER_API_KEY=xxxxxxxx
```

---

## 6. Lints 与代码规范

`analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_literals_to_create_immutables: true
    avoid_print: true
    use_key_in_widget_constructors: true
```

---

## 7. Git 配置

`.gitignore` 重点条目：

```
# Flutter
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
build/
*.iml
.idea/
.vscode/

# Secrets
assets/.env
android/key.properties
**/google-services.json
**/GoogleService-Info.plist

# OS
.DS_Store
Thumbs.db
```

---

## 8. CI/CD（建议）

| 阶段 | 工具 | 任务 |
|------|------|------|
| Lint | GitHub Actions | `flutter analyze`、`dart format --set-exit-if-changed` |
| Test | GitHub Actions | `flutter test` |
| Build Android | Codemagic / GitHub Actions | `flutter build apk --release` |
| Build iOS | Codemagic / Xcode Cloud | `flutter build ios --release` |
| Deploy | App Store Connect / Google Play Console | TestFlight / Internal Testing |

---

## 9. Supabase 配置

| 项 | 值 |
|----|-----|
| Project Region | Asia Pacific (Singapore) ap-southeast-1 |
| Plan | Pro（生产）/ Free（开发） |
| DB | Postgres 15 |
| Auth Providers | Email + Phone OTP + Apple + Google |
| Storage Buckets | trip-covers, activity-photos, scenic-images, scenic-audio, memory-photos, user-avatars |
| RLS | 默认所有表启用，按 user_id 隔离 |

---

## 10. 第三方服务

| 服务 | 用途 | 备选 |
|------|------|------|
| LLM | OpenAI GPT-4o-mini / Claude Haiku / 通义千问 | 多渠道并存 |
| 天气 | 和风天气 API | OpenWeather |
| 地图 | OpenStreetMap (flutter_map) | 高德/Google Maps |
| 推送 | OneSignal | FCM |
| 错误监控 | Sentry | - |
| 埋点 | PostHog | - |

---

## 11. 版本管理

- main 分支：可发布
- develop 分支：日常开发
- feature/* 分支：单一功能
- 提交规范：Conventional Commits（feat/fix/refactor/docs/style/test）

---

## 12. 测试策略

- 单元测试：repository, model, utils
- Widget测试：每个 feature 主屏幕至少1个测试
- 集成测试：关键路径（创建行程→生成行程→查看行程）
- 覆盖率目标：核心业务 80%+
