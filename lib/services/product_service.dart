import 'package:supabase_flutter/supabase_flutter.dart';

class ProductService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Ambil semua produk
  Future<List<Map<String, dynamic>>> getAllProducts() async {
    try {
      final data = await supabase.from('products').select();
      // pastikan tipe data Map<String,dynamic>
      return List<Map<String, dynamic>>.from(
          (data as List).map((e) => Map<String, dynamic>.from(e)));
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }

  // Tambah produk baru
  Future<void> addProduct(Map<String, dynamic> data) async {
    try {
      await supabase.from('products').insert(data);
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  // Update produk
  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    try {
      await supabase.from('products').update(data).eq('id', id);
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  // Hapus produk
  Future<void> deleteProduct(String id) async {
    try {
      await supabase.from('products').delete().eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }
}