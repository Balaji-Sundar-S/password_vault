import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../utils/logger.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  static late final SupabaseClient client;

  static Future<void> initialize() async {
    final supabaseUrl = dotenv.env['SUPABASE_URL'];
    final supabaseKey = dotenv.env['SUPABASE_ANON_KEY'];

    if (supabaseUrl == null || supabaseKey == null) {
      AppLogger.error('Supabase URL or Key missing in .env file');
      throw Exception('Missing Supabase credentials');
    }

    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

    client = Supabase.instance.client;
    AppLogger.success('Supabase Initialized Successfully');
  }
}
