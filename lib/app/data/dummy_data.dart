import 'package:flutter/material.dart';
import 'package:umkmku/app/data/models/product.dart';

/// Data contoh. Nanti diganti dari REST API / SQLite / Firebase.
class DummyData {
  static const categories = ['Semua', 'Makanan', 'Kerajinan', 'Fashion'];

  static const products = [
    Product(
      id: 1,
      name: 'Keripik Tempe Renyah',
      price: 18000,
      color: Color(0xFFE9C98A),
      seller: 'Toko Berkah Rasa',
      stock: 48,
      desc: 'Keripik tempe tipis, gurih, dibuat setiap hari dari kedelai pilihan. Tanpa pengawet.',
    ),
    Product(
      id: 2,
      name: 'Batik Tulis Jombang',
      price: 185000,
      color: Color(0xFFC8552B),
      seller: 'Batik Mbak Ayu',
      stock: 10,
      desc: 'Batik tulis motif khas Jombang, dikerjakan tangan oleh pengrajin lokal.',
    ),
    Product(
      id: 3,
      name: 'Madu Hutan Asli',
      price: 65000,
      color: Color(0xFFF2B84B),
      seller: 'Madu Lereng',
      stock: 30,
      desc: 'Madu hutan murni tanpa campuran, botol 250 ml.',
    ),
    Product(
      id: 4,
      name: 'Tas Anyaman Bambu',
      price: 95000,
      color: Color(0xFF8FB59E),
      seller: 'Kriya Rotan Yani',
      stock: 12,
      desc: 'Tas anyaman bambu kuat dan ringan, cocok untuk harian.',
    ),
  ];

  static const userOrders = [
    AppOrder('Keripik Tempe x2, Madu x1', 'Pesanan 24 Nov', 'Diproses', Color(0xFFE9C98A)),
    AppOrder('Tas Anyaman Bambu', 'Pesanan 21 Nov', 'Dikirim', Color(0xFF8FB59E)),
    AppOrder('Batik Tulis Jombang', 'Pesanan 15 Nov', 'Selesai', Color(0xFFC8552B)),
  ];

  static const incomingOrders = [
    AppOrder('Keripik Tempe x3', 'Sari, Jombang', 'Diproses', Color(0xFFE9C98A)),
    AppOrder('Madu Hutan x1', 'Budi, Mojokerto', 'Diproses', Color(0xFFF2B84B)),
    AppOrder('Tas Anyaman x2', 'Dewi, Surabaya', 'Dikirim', Color(0xFF8FB59E)),
  ];
}
