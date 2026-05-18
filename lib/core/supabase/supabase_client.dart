import 'package:supabase_flutter/supabase_flutter.dart';

class AppSupabaseClient {
  static Supabase? _instance;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://your-supabase-url.supabase.co',
      anonKey: 'your-anon-key',
    );
    _instance = Supabase.instance;
  }

  static Supabase get instance {
    if (_instance == null) {
      throw Exception('Supabase not initialized');
    }
    return _instance!;
  }
}
