import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

// Provider untuk user saat ini
final authUserProvider = StateProvider((ref) => ref.read(authServiceProvider).currentUser);