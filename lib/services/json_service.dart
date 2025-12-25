import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class JsonService {
  static Future<List<Product>> loadProducts() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/products.json',
      );
      final List<dynamic> data = json.decode(response);
      return data.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      print('Error loading products: $e');
      return _getDemoProducts();
    }
  }

  static List<Product> _getDemoProducts() {
    return [
      Product(
        id: '1',
        name: 'Smartphone Android Pro',
        price: '2999 DH',
        description: '128 Go, 8 Go RAM, Caméra 108MP, Écran AMOLED 6.7"',
        imagePath: 'assets/products/phone.png',
        category: 'Phones',
        rating: 4.8,
        reviews: 342,
        isNew: true,
        isFeatured: true,
        features: ['5G', 'Charge rapide 65W', 'Triple caméra', 'Android 14'],
      ),
      Product(
        id: '2',
        name: 'Laptop Gaming Pro',
        price: '12999 DH',
        description: 'Intel i7, RTX 4060, 16GB RAM, SSD 512GB',
        imagePath: 'assets/products/laptop.png',
        category: 'Laptops',
        rating: 4.7,
        reviews: 218,
        isFeatured: true,
        features: ['RTX 4060', '165Hz', 'RGB Keyboard', 'WiFi 6E'],
      ),
      Product(
        id: '3',
        name: 'SmartWatch Elite',
        price: '1299 DH',
        description: 'Écran OLED, GPS, Étanche, Suivi santé avancé',
        imagePath: 'assets/products/watch.png',
        category: 'Watch',
        rating: 4.6,
        reviews: 567,
        isNew: true,
        features: ['GPS intégré', 'Étanche 50m', 'ECG', '7 jours autonomie'],
      ),
      Product(
        id: '4',
        name: 'Console Gaming X',
        price: '4599 DH',
        description: '4K, 120fps, 1TB SSD, Ray Tracing',
        imagePath: 'assets/products/gaming.png',
        category: 'Gaming',
        rating: 4.9,
        reviews: 892,
        isFeatured: true,
        features: ['4K 120fps', 'Ray Tracing', '1TB SSD', 'HDR'],
      ),
      Product(
        id: '5',
        name: 'Écouteurs Pro',
        price: '899 DH',
        description: 'ANC, 30h autonomie, USB-C, IPX4',
        imagePath: 'assets/products/earbuds.png',
        category: 'Accessoires',
        rating: 4.5,
        reviews: 423,
        features: ['ANC active', '30h batterie', 'IPX4', 'Bluetooth 5.3'],
      ),
      Product(
        id: '6',
        name: 'Tablette Pro 12"',
        price: '5499 DH',
        description: '12.9" OLED, M2, 256GB, 5G',
        imagePath: 'assets/products/tablet.png',
        category: 'Phones',
        rating: 4.8,
        reviews: 156,
        isNew: true,
        features: ['M2 chip', '12.9" OLED', '5G', 'Face ID'],
      ),
    ];
  }
}
