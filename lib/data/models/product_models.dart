class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String? location;
  final String? condition;
  final String? imageUrl;
  final String userId;
  final DateTime createdAt;
  final bool featured;
  final bool isActive;
  final bool isSold;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    this.location,
    this.condition,
    this.imageUrl,
    required this.userId,
    required this.createdAt,
    this.featured = false,
    this.isActive = true,
    this.isSold = false,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      category: json['category'] ?? '',
      location: json['location'],
      condition: json['condition'],
      imageUrl: json['image_url'],
      userId: json['user_id'],
      createdAt: DateTime.parse(json['created_at']),
      featured: json['featured'] ?? false,
      isActive: json['is_active'] ?? true,
      isSold: json['is_sold'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'price': price,
      'category': category,
      'location': location,
      'condition': condition,
      'image_url': imageUrl,
      'user_id': userId,
      'featured': featured,
      'is_active': isActive,
      'is_sold': isSold,
    };
  }

  ProductModel copyWith({bool? isSold, bool? isActive}) {
    return ProductModel(
      id: id,
      title: title,
      description: description,
      price: price,
      category: category,
      location: location,
      condition: condition,
      imageUrl: imageUrl,
      userId: userId,
      createdAt: createdAt,
      featured: featured,
      isActive: isActive ?? this.isActive,
      isSold: isSold ?? this.isSold,
    );
  }
}
