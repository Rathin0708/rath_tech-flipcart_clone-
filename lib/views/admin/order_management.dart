import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class OrderManagementScreen extends StatelessWidget {
  const OrderManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Management'),
        backgroundColor: AppColors.secondaryBlue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        itemBuilder: (context, index) => Card(
          child: ExpansionTile(
            title: Text('Order #FK9876$index'),
            subtitle: Text('Status: ${index % 2 == 0 ? 'Delivered' : 'Pending'}'),
            trailing: const Text('₹1,299', style: TextStyle(fontWeight: FontWeight.bold)),
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Customer: Rathin Tech'),
                    Text('Address: 123 Tech Street, New Delhi'),
                    SizedBox(height: 8),
                    Text('Items:', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('- Samsung Galaxy S21 Ultra'),
                    Text('- Leather Back Case'),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('Update Status')),
                    const SizedBox(width: 8),
                    OutlinedButton(onPressed: () {}, child: const Text('Cancel Order')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
