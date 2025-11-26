import 'package:supabase_flutter/supabase_flutter.dart';


class SupabaseConfig {
static Future<void> init() async {
await Supabase.initialize(
url: const String.fromEnvironment('https://vtgufmzhqyabqjjbitxw.supabase.co', defaultValue: 'https://vtgufmzhqyabqjjbitxw.supabase.co'),
anonKey: const String.fromEnvironment('sb_publishable_VrTpaOqZMm9UwlFmi-04Ig_JNNE3Vtq', defaultValue: 'sb_publishable_VrTpaOqZMm9UwlFmi-04Ig_JNNE3Vtq'),
);
}
}