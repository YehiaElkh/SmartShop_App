class Product {
  final String id;
  final String name;
  final String price;
  final String description;
  final String imagePath;
  final String category;
  final double rating;
  final int reviews;
  final bool isNew;
  final bool isFeatured;
  final List<String> features;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
    required this.category,
    this.rating = 4.5,
    this.reviews = 0,
    this.isNew = false,
    this.isFeatured = false,
    this.features = const [],
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      price: json['price'] ?? '',
      description: json['description'] ?? json['desc'] ?? '',
      imagePath: json['imagePath'] ?? json['image'] ?? '',
      category: json['category'] ?? 'Général',
      rating: (json['rating'] ?? 4.5).toDouble(),
      reviews: json['reviews'] ?? 0,
      isNew: json['isNew'] ?? false,
      isFeatured: json['isFeatured'] ?? false,
      features:
          json['features'] != null ? List<String>.from(json['features']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'imagePath': imagePath,
      'category': category,
      'rating': rating,
      'reviews': reviews,
      'isNew': isNew,
      'isFeatured': isFeatured,
      'features': features,
    };
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'imagePath': imagePath,
      'category': category,
      'rating': rating,
      'reviews': reviews,
    };
  }
}
