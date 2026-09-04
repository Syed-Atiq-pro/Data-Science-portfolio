import 'package:supabase_flutter/supabase_flutter.dart';
class SupabaseService { static Future<void> initialize({required String url, required String anonKey}) => Supabase.initialize(url: url, anonKey: anonKey, authOptions: const FlutterAuthClientOptions(authFlowType: AuthFlowType.pkce)); static SupabaseClient get client => Supabase.instance.client; }
