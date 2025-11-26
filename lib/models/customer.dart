class Pelanggan {
  final String id;
  final String nama;
  final String? email;
  final String? telepon;
  final String? alamat;

  Pelanggan({
    required this.id,
    required this.nama,
    this.email,
    this.telepon,
    this.alamat,
  });

  factory Pelanggan.fromJson(Map<String, dynamic> json) => Pelanggan(
    id: json['id'] as String,
    nama: json['nama'] as String,
    email: json['email'] as String?,
    telepon: json['telepon'] as String?,
    alamat: json['alamat'] as String?,
  );
}