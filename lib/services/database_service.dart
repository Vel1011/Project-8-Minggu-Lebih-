import 'package:supabase_flutter/supabase_flutter.dart';


class DatabaseService {
final supabase = Supabase.instance.client;


// Generic CRUD
Future<List<dynamic>> getAll(String table) async {
final res = await supabase.from(table).select();
return res as List<dynamic>;
}


Future<dynamic> getById(String table, String id) async {
final res = await supabase.from(table).select().eq('id', id).maybeSingle();
return res;
}


Future<dynamic> insert(String table, Map<String, dynamic> data) async {
final res = await supabase.from(table).insert(data).select();
return res;
}


Future<dynamic> update(String table, String id, Map<String, dynamic> data) async {
final res = await supabase.from(table).update(data).eq('id', id).select();
return res;
}


Future<dynamic> delete(String table, String id) async {
final res = await supabase.from(table).delete().eq('id', id).select();
return res;
}


// Specialized queries
Future<List<dynamic>> getProduk() async => await supabase.from('produk').select('*, kategori(nama)') as List<dynamic>;
Future<List<dynamic>> getKategori() async => await supabase.from('kategori').select() as List<dynamic>;
Future<List<dynamic>> getPelanggan() async => await supabase.from('pelanggan').select() as List<dynamic>;
Future<List<dynamic>> getStok() async => await supabase.from('stok').select('*, produk(nama)') as List<dynamic>;


Future<String> createPenjualan(Map<String, dynamic> data) async {
final res = await supabase.from('penjualan').insert(data).select().single();
return res['id'] as String;
}


Future<void> addPenjualanDetail(Map<String, dynamic> data) async {
await supabase.from('penjualan_detail').insert(data);
}
}