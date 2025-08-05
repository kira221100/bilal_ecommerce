class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final int quantity;
  final double? discountPercentage;
  final bool status;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    this.discountPercentage,
    required this.status,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
      discountPercentage: json['discountPercentage']?.toDouble(),
      status: json['status'],
    );
  }

  double get discountedPrice {
    if (discountPercentage == null || discountPercentage == 0) {
      return price;
    }
    return price - (price * discountPercentage! / 100);
  }
} 