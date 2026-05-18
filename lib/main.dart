import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_companion/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Supabase 暂未配置真实地址，先以 mock 模式启动。
  // 后续接入真实环境时取消注释：
  // await AppSupabaseClient.initialize();

  runApp(
    const ProviderScope(
      child: TravelCompanionApp(),
    ),
  );
}
