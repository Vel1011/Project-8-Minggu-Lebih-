class Product {
final String id;
final String nama;
final num harga;
final String sku;
final bool aktif;


Product({required this.id, required this.nama, required this.harga, required this.sku, required this.aktif});


factory Product.fromJson(Map<String, dynamic> json) => Product(
id: json['id'] as String,
nama: json['nama'] as String,
harga: json['harga'] as num,
sku: json['sku'] as String,
aktif: json['aktif'] as bool,
);
}