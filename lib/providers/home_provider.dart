import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';

class HomeProvider with ChangeNotifier {
  final List<Category> _categories = [
    Category(id: '1', title: 'Mobiles', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/22fddf3c7da4c4f4.png'),
    Category(id: '2', title: 'Electronics', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/69cff46101b602c3.png'),
    Category(id: '3', title: 'Fashion', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/82b3da51c911cc12.png'),
    Category(id: '4', title: 'Home', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/ab7e2c02110b64d5.png'),
    Category(id: '5', title: 'Appliances', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/0ff199d1bd27eb98.png'),
    Category(id: '6', title: 'Toys', imageUrl: 'https://rukminim1.flixcart.com/flap/128/128/image/dff3f7adcf3a90c6.png'),
  ];

  final List<String> _banners = [
    'https://rukminim1.flixcart.com/flap/844/440/image/edfb95f9c565d787.jpg',
    'https://rukminim1.flixcart.com/flap/844/440/image/edfb95f9c565d787.jpg',
    'https://rukminim1.flixcart.com/flap/844/440/image/edfb95f9c565d787.jpg',
  ];

  final List<Product> _featuredProducts = [
    Product(
      id: 'p1',
      title: 'Apple iPhone 14 (Blue, 128 GB)',
      imageUrl: 'https://rukminim1.flixcart.com/image/312/312/xif0q/mobile/3/q/i/-original-imagp6mwyzzpvhhd.jpeg',
      price: 58999,
      oldPrice: 69900,
      discount: 15,
      description: 'Super Retina XDR display, Advanced camera system...',
    ),
    Product(
      id: 'p2',
      title: 'SAMSUNG Galaxy S23 Ultra 5G (Green, 256 GB)',
      imageUrl: 'https://rukminim1.flixcart.com/image/312/312/xif0q/mobile/2/s/7/-original-imagmg6gktts6sfy.jpeg',
      price: 109999,
      oldPrice: 149999,
      discount: 26,
      description: 'Incredible camera, powerful processor...',
    ),
    Product(
      id: 'p3',
      title: 'Google Pixel 7 (Snow, 128 GB)',
      imageUrl: 'https://rukminim1.flixcart.com/image/312/312/xif0q/mobile/s/g/m/-original-imaggsueasvagg3v.jpeg',
      price: 49999,
      oldPrice: 59999,
      discount: 16,
      description: 'Pure Android experience...',
    ),
    Product(
      id: 'p4',
      title: 'Nothing Phone (2) (Dark Grey, 256 GB)',
      imageUrl: 'https://rukminim1.flixcart.com/image/312/312/xif0q/mobile/u/m/b/-original-imagrdef686gtxtu.jpeg',
      price: 44999,
      oldPrice: 54999,
      discount: 18,
      description: 'Unique design, powerful performance...',
    ),
  ];

  List<Category> get categories => _categories;
  List<String> get banners => _banners;
  List<Product> get featuredProducts => _featuredProducts;
}
