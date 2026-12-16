import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final int price;
  final Color color; // placeholder foto produk
  final String seller;
  final int stock;
  final String desc;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.color,
    required this.seller,
    required this.stock,
    required this.desc,
  });
}

class AppOrder {
  final String title;
  final String info;
  final String status;
  final Color color;

  const AppOrder(this.title, this.info, this.status, this.color);
}
