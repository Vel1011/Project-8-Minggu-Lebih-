import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/database_service.dart';


final pelangganListProvider = FutureProvider<List<dynamic>>((ref) async {
return DatabaseService().getPelanggan();
});