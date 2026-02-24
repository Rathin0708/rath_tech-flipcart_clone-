import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/app_colors.dart';
import '../../../viewmodels/cart_viewmodel.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final cartViewModel = Provider.of<CartViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Order Summary')),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 2) {
            setState(() => _currentStep++);
          } else {
            _simulatePayment(context, cartViewModel);
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep--);
          }
        },
        steps: [
          Step(
            title: const Text('Address'),
            isActive: _currentStep >= 0,
            content: _buildAddressSection(),
          ),
          Step(
            title: const Text('Summary'),
            isActive: _currentStep >= 1,
            content: _buildOrderSummary(cartViewModel),
          ),
          Step(
            title: const Text('Payment'),
            isActive: _currentStep >= 2,
            content: _buildPaymentSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text('Rathin Tech', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Spacer(),
              Icon(Icons.check_circle, color: AppColors.primaryBlue),
            ],
          ),
          const SizedBox(height: 8),
          const Text('123, Tech Street, Digital Nagar,\nNew Delhi - 110001'),
          const SizedBox(height: 8),
          const Text('Phone: 9876543210', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          OutlinedButton(onPressed: () {}, child: const Text('Edit Address')),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(CartViewModel viewModel) {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: viewModel.items.length,
          itemBuilder: (context, index) {
            final item = viewModel.items[index];
            return ListTile(
              leading: Image.network(item.product.imageUrl, width: 40),
              title: Text(item.product.title, maxLines: 1),
              subtitle: Text('Qty: ${item.quantity}'),
              trailing: Text('₹${item.product.price * item.quantity}'),
            );
          },
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('₹${viewModel.totalPrice}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return Column(
      children: [
        _buildPaymentOption('UPI', Icons.account_balance_wallet_outlined),
        _buildPaymentOption('Credit / Debit Card', Icons.credit_card),
        _buildPaymentOption('Net Banking', Icons.account_balance),
        _buildPaymentOption('Cash on Delivery', Icons.money),
      ],
    );
  }

  Widget _buildPaymentOption(String label, IconData icon) {
    return RadioListTile(
      value: label,
      groupValue: 'Cash on Delivery',
      onChanged: (val) {},
      secondary: Icon(icon, color: AppColors.primaryBlue),
      title: Text(label),
    );
  }

  void _simulatePayment(BuildContext context, CartViewModel viewModel) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Pop loading
      viewModel.clearCart();
      context.go('/order-success');
    });
  }
}
