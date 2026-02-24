import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        backgroundColor: AppColors.secondaryBlue,
      ),
      body: ListView.separated(
        itemCount: 20,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text('User $index'),
          subtitle: Text('user$index@example.com'),
          trailing: IconButton(onPressed: () {}, icon: const Icon(Icons.block, color: Colors.red)),
          onTap: () {},
        ),
      ),
    );
  }
}
