import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get supabaseUrl => dotenv.env['SUPABASE_URL']!;
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY']!;
  static String get googleServerClientId =>
      dotenv.env['GOOGLE_SERVER_CLIENT_ID']!;
  static String get googleClientId => dotenv.env['GOOGLE_CLIENT_ID']!;
}
