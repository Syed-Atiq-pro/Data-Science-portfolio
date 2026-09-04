import '../../data/remote/supabase_service.dart';
class ShareService { Future<Map<String, dynamic>?> resolve(String token) async => SupabaseService.client.rpc('resolve_share', params: {'p_token': token}).maybeSingle(); String path(String token) => '/share/${Uri.encodeComponent(token)}'; }
