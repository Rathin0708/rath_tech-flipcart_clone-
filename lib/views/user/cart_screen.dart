import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_colors.dart';
import '../../../viewmodels/cart_viewmodel.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: Consumer<CartViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.items.isEmpty) {
            return _buildEmptyCart(context);
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: viewModel.items.length,
                  itemBuilder: (context, index) {
                    final item = viewModel.items[index];
                    return _buildCartItem(context, viewModel, item);
                  },
                ),
              ),
              _buildPriceSummary(viewModel),
              _buildCheckoutButton(context, viewModel),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_cart_outlined, size: 100, color: AppColors.backgroundGrey),
          const SizedBox(height: 16),
          const Text('Your cart is empty!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Add items to it now', style: TextStyle(color: AppColors.textGrey)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go('/'),
            child: const Text('Shop Now'),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, CartViewModel viewModel, dynamic item) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(item.product.imageUrl, width: 80, height: 80, fit: BoxFit.contain),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('₹${item.product.price}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Text('₹${item.product.oldPrice}', style: const TextStyle(color: AppColors.textGrey, decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 8),
                    Text('${item.product.discount}% off', style: const TextStyle(color: AppColors.successGreen, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildQuantityControl(viewModel, item),
                    const Spacer(),
                    TextButton(
                      onPressed: () => viewModel.removeFromCart(item.product.id),
                      child: const Text('Remove', style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityControl(CartViewModel viewModel, dynamic item) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.backgroundGrey),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          IconButton(onPressed: () => viewModel.updateQuantity(item.product.id, -1), icon: const Icon(Icons.remove, size: 16)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          IconButton(onPressed: () => viewModel.updateQuantity(item.product.id, 1), icon: const Icon(Icons.add, size: 16)),
        ],
      ),
    );
  }

  Widget _buildPriceSummary(CartViewModel viewModel) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Price Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
          const Divider(),
          _buildSummaryRow('Price (${viewModel.items.length} items)', '₹${viewModel.totalPrice + viewModel.totalSavings}'),
          _buildSummaryRow('Discount', '- ₹${viewModel.totalSavings}', color: AppColors.successGreen),
          _buildSummaryRow('Delivery Charges', 'FREE', color: AppColors.successGreen),
          const Divider(),
          _buildSummaryRow('Total Amount', '₹${viewModel.totalPrice}', isBold: true),
          const Divider(),
          Text('You will save ₹${viewModel.totalSavings} on this order', style: const TextStyle(color: AppColors.successGreen, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: color)),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(BuildContext context, CartViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.backgroundGrey)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('₹${viewModel.totalPrice}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const Text('View Price Details', style: TextStyle(color: AppColors.primaryBlue, fontSize: 12)),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () => context.push('/checkout'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryYellow,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text('Place Order', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
