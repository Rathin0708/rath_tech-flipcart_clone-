import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_colors.dart';
import '../../../viewmodels/product_viewmodel.dart';
import '../../../viewmodels/cart_viewmodel.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().loadProductDetails(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart_outlined)),
        ],
      ),
      body: Consumer<ProductViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading || viewModel.selectedProduct == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final product = viewModel.selectedProduct!;
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProductImage(product.imageUrl, product.id),
                      _buildProductInfo(product),
                      _buildDescription(product.description),
                      _buildReviews(product),
                    ],
                  ),
                ),
              ),
              _buildBottomButtons(context, product),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProductImage(String url, String id) {
    return Container(
      height: 300,
      width: double.infinity,
      color: Colors.white,
      child: Stack(
        children: [
          Center(
            child: Hero(
              tag: 'product-$id',
              child: CachedNetworkImage(
                imageUrl: url,
                fit: BoxFit.contain,
                placeholder: (context, url) => Container(color: Colors.grey[100]),
                errorWidget: (context, url, error) => const Icon(Icons.image, size: 100, color: AppColors.textGrey),
              ),
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.favorite_border, color: AppColors.textGrey, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfo(dynamic product) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(product.title, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.successGreen,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Text('${product.rating}', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    const Icon(Icons.star, color: Colors.white, size: 12),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text('${product.reviewsCount} Ratings', style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('₹${product.price}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(width: 10),
              Text('₹${product.oldPrice}', style: const TextStyle(fontSize: 14, color: AppColors.textGrey, decoration: TextDecoration.lineThrough)),
              const SizedBox(width: 10),
              Text('${product.discount}% off', style: const TextStyle(fontSize: 14, color: AppColors.successGreen, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(String description) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Product Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildReviews(dynamic product) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(top: 8, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Ratings & Reviews', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          Center(child: Text('No reviews yet', style: TextStyle(color: AppColors.textGrey))),
        ],
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context, dynamic product) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.backgroundGrey)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                context.read<CartViewModel>().addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to Cart'), duration: Duration(seconds: 1)),
                );
              },
              child: const Text('Add to Cart', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: Container(
              height: double.infinity,
              color: AppColors.primaryYellow,
              child: TextButton(
                onPressed: () {
                  context.read<CartViewModel>().addToCart(product);
                  context.push('/cart');
                },
                child: const Text('Buy Now', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
