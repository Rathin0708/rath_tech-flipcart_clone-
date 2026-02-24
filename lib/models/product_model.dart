class Product {
  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final double oldPrice;
  final int discount;
  final String category;
  final double rating;
  final int reviewsCount;
  final String description;

  Product({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.category,
    required this.rating,
    required this.reviewsCount,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      imageUrl: json['imageUrl'],
      price: json['price'].toDouble(),
      oldPrice: json['oldPrice'].toDouble(),
      discount: json['discount'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      reviewsCount: json['reviewsCount'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'imageUrl': imageUrl,
    'price': price,
    'oldPrice': oldPrice,
    'discount': discount,
    'category': category,
    'rating': rating,
    'reviewsCount': reviewsCount,
    'description': description,
  };
}
