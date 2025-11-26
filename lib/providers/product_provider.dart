import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/product_service.dart';

// Provider ProductService
final productServiceProvider = Provider<ProductService>((ref) {
  return ProductService();
});

// StateNotifier untuk list produk
class ProductNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  final Ref ref;

  ProductNotifier(this.ref) : super([]) {
    // loadProducts di microtask supaya provider siap
    Future.microtask(() => loadProducts());
  }

  Future<void> loadProducts() async {
    try {
      final service = ref.read(productServiceProvider);
      final data = await service.getAllProducts();
      state = List<Map<String, dynamic>>.from(
          data.map((e) => Map<String, dynamic>.from(e)));
    } catch (e) {
      print('Error loadProducts: $e');
    }
  }

  Future<void> addProduct(Map<String, dynamic> data) async {
    await ref.read(productServiceProvider).addProduct(data);
    await loadProducts();
  }

  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    await ref.read(productServiceProvider).updateProduct(id, data);
    await loadProducts();
  }

  Future<void> deleteProduct(String id) async {
    await ref.read(productServiceProvider).deleteProduct(id);
    await loadProducts();
  }
}

// Provider utama untuk ProductNotifier
final productProvider =
    StateNotifierProvider<ProductNotifier, List<Map<String, dynamic>>>(
        (ref) => ProductNotifier(ref));
