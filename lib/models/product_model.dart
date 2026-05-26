/// Product entity — ready for JSON/API serialization later.
class ProductModel {
  final String id;
  final String name;
  final String image;
  final double price;
  final double rating;
  final String description;
  final String category;
  final int discount;
  int quantity;
  bool isFavorite;
  final String storeType;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.description,
    required this.category,
    this.discount = 0,
    this.quantity = 0,
    this.isFavorite = false,
    required this.storeType,
  });

  double get discountedPrice =>
      discount > 0 ? price * (1 - discount / 100) : price;

  String get formattedPrice => '₹${discountedPrice.toStringAsFixed(0)}';

  String get formattedOriginalPrice => '₹${price.toStringAsFixed(0)}';

  bool get hasDiscount => discount > 0;

  ProductModel copyWith({
    int? quantity,
    bool? isFavorite,
  }) {
    return ProductModel(
      id: id,
      name: name,
      image: image,
      price: price,
      rating: rating,
      description: description,
      category: category,
      discount: discount,
      quantity: quantity ?? this.quantity,
      isFavorite: isFavorite ?? this.isFavorite,
      storeType: storeType,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      description: json['description'] as String,
      category: json['category'] as String,
      discount: json['discount'] as int? ?? 0,
      quantity: json['quantity'] as int? ?? 0,
      isFavorite: json['isFavorite'] as bool? ?? false,
      storeType: json['storeType'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'image': image,
        'price': price,
        'rating': rating,
        'description': description,
        'category': category,
        'discount': discount,
        'quantity': quantity,
        'isFavorite': isFavorite,
        'storeType': storeType,
      };
}
